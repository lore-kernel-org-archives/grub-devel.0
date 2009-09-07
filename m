Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mkb8j-00058i-R4
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2009 06:08:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mkb8h-00058b-Aq
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:07:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mkb8a-00057x-V4
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:07:58 -0400
Received: from [199.232.76.173] (port=36882 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mkb8a-00057u-Pz
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:07:52 -0400
Received: from mail-pz0-f199.google.com ([209.85.222.199]:55392)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mkb8a-0007Wb-6f
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:07:52 -0400
Received: by pzk37 with SMTP id 37so831479pzk.26
	for <grub-devel@gnu.org>; Mon, 07 Sep 2009 03:07:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=9FFfPT9sWQO3dYTcicjXhCaE5Kxmj4ddyZYnWpw0jlQ=;
	b=XLkPGXo1AJITDx9E8XSTnYQsonL+RFMcF2G1KybdpCVYeW6C1wo+Ph+osr64FB8s1T
	apukczEERlC9hCgpzKwXxgPa4p/144PQ6u3RWUM4bTfaMcUVKQl03j9kxCIMfSn0U5FW
	1Iy6xjnv5d1sEj3dQF+LPKB1lhftJkWKmx4LA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Ob38RhIfWAuGLwMQqE1wI6bqkCLN7+AjlZli0h/MvT9543sJmd1VZLoSZiRquiy8ZD
	FffHh+6Mak0uGKmwj3Sba0XDsZrjLMMIHYeNd8hXqZ9Qz46f0kQw0BWsx2LGXneSksot
	HW+0lZADgPZEBAv9SdypfsYa8Od83MrxkMhmU=
MIME-Version: 1.0
Received: by 10.140.194.5 with SMTP id r5mr3352431rvf.125.1252318068305; Mon, 
	07 Sep 2009 03:07:48 -0700 (PDT)
In-Reply-To: <20090907093030.GL13423@riva.ucam.org>
References: <20090907093030.GL13423@riva.ucam.org>
Date: Mon, 7 Sep 2009 18:07:48 +0800
Message-ID: <ca0f59980909070307h43bcdeaapedb8fbeef663120b@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>,
	debian-boot@lists.debian.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: Mad idea: grub-fuse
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
X-List-Received-Date: Mon, 07 Sep 2009 10:07:59 -0000

On Mon, Sep 7, 2009 at 5:30 PM, Colin Watson<cjwatson@ubuntu.com> wrote:
> os-prober mounts filesystems using Linux's filesystem drivers. This of
> course means that we have to go to special lengths to avoid replaying
> journals (we don't yet, but we should), we have to load huge piles of
> filesystem modules, etc.
>
> Today's crazy idea was to implement a FUSE wrapper for grub-fstest,
> thereby providing a read-only filesystem mount using GRUB's filesystem
> drivers. There would be lots of things you probably wouldn't be able to
> do this way, but it would be enough to support os-prober (which could of
> course only use this optionally, but even so).
>
> I can't decide whether or not this is a terrible idea, so I'm sending
> mail in case somebody thinks it's a good idea and wants to run with it.
> :-)

Hi,

Actually I've considered this before. My goal is to add a mini FUSE fs
interface so that it can have read/write support in grub2 ! Of course,
the startup fs modules are still read-only, but after entering normal
mode, users can switch to the fuse driver for more functionality.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


