Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTdll-00055X-RG
	for mharc-grub-devel@gnu.org; Mon, 25 Feb 2008 08:53:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTdlk-000553-Fb
	for grub-devel@gnu.org; Mon, 25 Feb 2008 08:53:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTdli-00054K-RG
	for grub-devel@gnu.org; Mon, 25 Feb 2008 08:53:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTdli-00054A-G5
	for grub-devel@gnu.org; Mon, 25 Feb 2008 08:53:22 -0500
Received: from ti-out-0910.google.com ([209.85.142.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JTdlh-0000id-Uf
	for grub-devel@gnu.org; Mon, 25 Feb 2008 08:53:22 -0500
Received: by ti-out-0910.google.com with SMTP id a20so941358tia.10
	for <grub-devel@gnu.org>; Mon, 25 Feb 2008 05:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=AWD853Y6yH5n2bRj5si2DkMpaOaQWxtA7/YqUQBdB34=;
	b=A5OHxiGcU9WG3qLM0BRd/gaFrUlUhioKwTmbm1iFrpb75rQ1b/nNBTIsHXAFSPmYvMyOc/+7d4os8sAMKDKsFE38ThwLzpfIWmnguNRhZnahH+uQCFMXlbkG4fS46KrRzxT5CVRQtmcXpDo1p4Tw+75UemOZJ5s0FfdvZQLSRyQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=cFpoLrUAUfxARah1JJt7KYCwDAJ5FRqQQ/WRr+QwmgStS2I7gNrrOf2yhDBOZIu1PPXvxYla//aKVfuVnUtxuqmqFpiYMUwlNsUOdGmM/LRS0JviPFyQjCKR1Mhs4s8umQcu17Ns8OZb1CqS6ggh4vJW63hbdwujrHuHBOyufR4=
Received: by 10.110.49.6 with SMTP id w6mr1998369tiw.2.1203947599620;
	Mon, 25 Feb 2008 05:53:19 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Mon, 25 Feb 2008 05:53:19 -0800 (PST)
Message-ID: <ca0f59980802250553u2f0f7b0amcba5b41e6388fed1@mail.gmail.com>
Date: Mon, 25 Feb 2008 21:53:19 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <511f47f50802250545v250797bdm8d2b6f8bc0d90ece@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <511f47f50802250545v250797bdm8d2b6f8bc0d90ece@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2 doesn't parse .jpeg files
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
X-List-Received-Date: Mon, 25 Feb 2008 13:53:24 -0000

On Mon, Feb 25, 2008 at 9:45 PM, shirish <shirishag75@gmail.com> wrote:
> Hi all,
>           I'm using grub 1.96+20080203-1ubuntu1 . Now in the directory
>  /usr/share/images/desktop-base/ there are quite few images which are
>  there. While some of the images work some didn't . Especially the
>  .jpg/,jpeg files. (I don't remember which extension it was for I'm on
>  a different machine atm. )
>           Another thing can one have any stuff from deviantart.com or
>  openclipart.org which is .png & has the required resolution or not? I
>  just have to add it to the path & that's it or something else also has
>  to be done?
>  --

Please upload the ones that doesn't work.

-- 
Bean


