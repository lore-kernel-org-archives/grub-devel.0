Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JE9Fk-00028u-0j
	for mharc-grub-devel@gnu.org; Sun, 13 Jan 2008 15:16:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JE9Fh-00028e-LG
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:16:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JE9Fg-00026n-1m
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:16:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JE9Ff-00026i-Uf
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:16:15 -0500
Received: from an-out-0708.google.com ([209.85.132.242])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JE9Ff-0002xf-Mc
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:16:15 -0500
Received: by an-out-0708.google.com with SMTP id c25so353229ana.84
	for <grub-devel@gnu.org>; Sun, 13 Jan 2008 12:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=CSuHydA9/WbaKzlx3sHXmuVI2scpnrVlu/A3x1lYnbw=;
	b=nvEhCDilnisClS1JSiksBTtQIVSRHXViajJ+dSqSeMm7vVieHrBhjxcBqnNPYM5oZkxur3dpn4pUrCoxxQm/Re+eu/gde9zJFx11ceOcnQeTJUAMKIvRv3OAzigMkAv8SLhKt2zP7mDLfhruaKNt+0iBYa0/cWtbm0pEkXeSj2k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=L19adTL/acD/YZt99/8mM53B4YR7dKNYljky0AkZPJqtGTuqCz7QRQQH4wnGVYbRhVTu6NIE1gcLwdv1QYZcl0i0PaJwzqHJPXd1heUZCqNiSPb3BkT26PvbU5ko/h5533DfjK43FoYiGyz/OhC01NL8et7hjZ6DVWjyGsJL0Vw=
Received: by 10.100.215.5 with SMTP id n5mr12314491ang.20.1200255375152;
	Sun, 13 Jan 2008 12:16:15 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Sun, 13 Jan 2008 12:16:15 -0800 (PST)
Message-ID: <ca0f59980801131216t1637633ao5f0af7e2bc4f532e@mail.gmail.com>
Date: Mon, 14 Jan 2008 04:16:15 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200801132051.53894.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980708030906i186b920ch260f55fb14a4c31a@mail.gmail.com>
	<ca0f59980801050304n1e40425dg1a496cdf0599b7a6@mail.gmail.com>
	<ca0f59980801122338g72b4bdb3re61d791ea88cf2ae@mail.gmail.com>
	<200801132051.53894.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Transparent decompression with file system filter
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
X-List-Received-Date: Sun, 13 Jan 2008 20:16:18 -0000

On Jan 14, 2008 3:51 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Sunday 13 January 2008 08:38, Bean wrote:
> > Hi,
> >
> > any suggestion about this patch ? i would like to commit it soon.
>
> I am sorry that I forgot to reply.
>
> I would like to know how you intend to approach the following issues:
>
> - If you want to support, for example, an ecrypted and compressed file, in the
> current implementation, each hook must try other hooks recursively. I believe
> that this should be done at grub_file_open_ex rather than at every hook. Is
> there any pitfall with this way?

currently, at most one hook is applied to one file, recursive hook can
be messy. but we can add a priority value, this would allow the hooks
to be apply in a particular order.

>
> - There are some cases where the user wants to skip some decoding features
> (i.e. decryptions and decompressions). For instance, gunzip does not make
> sense for initrd, since the linux kernel performs this. But if the user uses
> other compression algorithms (e.g. LZMA), GRUB must decompress it before
> transferring control to the kernel. Or, in the case of Multiboot modules, an
> OS image might want to keep compressed modules as they are, but have GRUB to
> decrypt them, if they are encrypted. How does the user select which hooks
> should be applied (from the viewpoint of UI)?

i think this can be controlled by variables, for example, we can use
filehook.gzip to control whether or not to use gzip, etc.

-- 
Bean


-- 
Bean


