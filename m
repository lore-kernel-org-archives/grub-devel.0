Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KCSKk-0000kz-1p
	for mharc-grub-devel@gnu.org; Sat, 28 Jun 2008 00:46:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KCSKi-0000ku-Le
	for grub-devel@gnu.org; Sat, 28 Jun 2008 00:46:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KCSKg-0000kh-RY
	for grub-devel@gnu.org; Sat, 28 Jun 2008 00:46:43 -0400
Received: from [199.232.76.173] (port=33986 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KCSKg-0000ke-Nj
	for grub-devel@gnu.org; Sat, 28 Jun 2008 00:46:42 -0400
Received: from po-out-1718.google.com ([72.14.252.157]:65063)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KCSKg-0005cs-CB
	for grub-devel@gnu.org; Sat, 28 Jun 2008 00:46:42 -0400
Received: by po-out-1718.google.com with SMTP id c31so1840374poi.1
	for <grub-devel@gnu.org>; Fri, 27 Jun 2008 21:46:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=o8jiWQLdUrOIGQGoNd16lrl+NEqMa+Mvv6/S5Lxc31o=;
	b=tWqezcq0hcWsYIK7Yb2Zi8ZiI3AfAzNKMEqT8FVfksTKQzoo+dLVwmZDzBFkzrudsq
	Zq7WH5zEOhcnpYBI9DBh1dr6vbasntdNbSdnwBc4HH66iyNrgvMKZLgWxUcKiZIWi3kY
	3Us8/pJRrGEXxfHsm3iQ5N9H9g9jihPF5adI8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=TPoFEx787CHfOkOS0GTc/HLPYmRnpDVXN70uRlnL2OfwRJ67yaF3YeY87fWZWImE4L
	RyeEPsnpjZKWoXgDpvcrge0l5RnNess1KEC1AdLhh/Hb2iulleD3F1L1QBBI8SHsVMpv
	DpuCqKQnErHc0jv0Utp84E5GzngY5HQW9HAYQ=
Received: by 10.110.53.14 with SMTP id b14mr2141601tia.8.1214628399213;
	Fri, 27 Jun 2008 21:46:39 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 27 Jun 2008 21:46:39 -0700 (PDT)
Message-ID: <ca0f59980806272146q32527500iddcd0b2a7ae8c37b@mail.gmail.com>
Date: Sat, 28 Jun 2008 12:46:39 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1214601899.9513.58.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1214601899.9513.58.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC PATCH] Sector 2 of non-embedded core.img: write early or
	patch later?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 28 Jun 2008 04:46:44 -0000

On Sat, Jun 28, 2008 at 5:24 AM, Pavel Roskin <proski@gnu.org> wrote:
> Hello!
>
> We have a serious problem with installing onto partitions (e.g.
> grub-install /dev/sda1) and drives with geometry that doesn't leave
> enough space for core.img to be embedded before the first partition.
> While it's not a desirable configuration, it should work, but it
> doesn't.
>
> Either we should write sector 2 before the core.img is checked for
> readability or we should delay patching sector 2 in memory until the
> verification is done.  Otherwise, the verification will fail.
>
> Delayed patching changes nothing in terms of I/O but needs a longer
> patch and won't scale well if we want to put more information into
> sector 2, as we'll need to cache more data.
>
> Writing sector 2 early is less intrusive in terms of code, but may be
> slower e.g. on floppies.  It's probably more reliable because we verify
> that the modified sector 2 made it to the filesystem.
>
> I tend to prefer the later ("write early") approach, but I'd like to see
> some feedback before I commit it.
>
> Both proposed patches are attached.

Hi,

Here are some thoughts:

1, We can store the original content before making change.

2, Or when we modify data, we change both of the buffer, so that the
comparison would not fail.

-- 
Bean


