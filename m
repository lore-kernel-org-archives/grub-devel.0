Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JQ1Kf-00028F-Tb
	for mharc-grub-devel@gnu.org; Fri, 15 Feb 2008 09:14:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JQ1Kd-00025i-9t
	for grub-devel@gnu.org; Fri, 15 Feb 2008 09:14:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JQ1Kb-00025W-Qg
	for grub-devel@gnu.org; Fri, 15 Feb 2008 09:14:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JQ1Kb-00025T-NH
	for grub-devel@gnu.org; Fri, 15 Feb 2008 09:14:25 -0500
Received: from ti-out-0910.google.com ([209.85.142.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JQ1Kb-0008K5-A2
	for grub-devel@gnu.org; Fri, 15 Feb 2008 09:14:25 -0500
Received: by ti-out-0910.google.com with SMTP id a20so602689tia.10
	for <grub-devel@gnu.org>; Fri, 15 Feb 2008 06:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=/gushI1vcs6iZv+mC7fHpgYr3kHSl/1jA1pEV1khEYc=;
	b=KgQs2SdOdI0yvAYKxg7kB1BmRMw0YJgkAstaLbyA4qrT9an01Sw9e/nynTDPZ+0R4nYzGY06aSDEsa+JZwknfiyv0uKEqfQkRuiI5MX6jlDgSoIZXEYzi96nHIALZnv14CC6bRMTCgGtaos83ZKij/ZlsHz6tL3vrLto0piZtE4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=O95hzxZvmvUZA/XqXrMD+tkeyCQVwn7jKWNqf46paFhUHeXNUqC9b12saAFddbmskAEoyt/O5obQNX2H3Jwx/1N+ydNxaAv7SAkvCn9Huhg9eLefyOmeBXond3rvwca47wK5LS2JuBcxNzZ9wEE+0Is8tEoxHsr1MNfBtUcd/KU=
Received: by 10.110.92.8 with SMTP id p8mr2188161tib.20.1203084863464;
	Fri, 15 Feb 2008 06:14:23 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Fri, 15 Feb 2008 06:14:23 -0800 (PST)
Message-ID: <ca0f59980802150614k5b1e1295s29c9a4648db73ed8@mail.gmail.com>
Date: Fri, 15 Feb 2008 22:14:23 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <fp442l$dpl$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<20080212111902.GC18073@thorin>
	<ca0f59980802121047i1b482dacvb606b120fbdfc5b6@mail.gmail.com>
	<20080212193650.GA3319@thorin>
	<ca0f59980802130240nfa34e5fw8b02ddf297ea6c84@mail.gmail.com>
	<fov95d$7sn$1@ger.gmane.org>
	<ca0f59980802130937w19d47caap68e43c19ebcb90d7@mail.gmail.com>
	<fovk0e$j4c$1@ger.gmane.org>
	<ca0f59980802131843u7524dc5ew1d32cc07448306c7@mail.gmail.com>
	<fp442l$dpl$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Fri, 15 Feb 2008 14:14:27 -0000

On Fri, Feb 15, 2008 at 9:29 PM, walt <wa1ter@myrealbox.com> wrote:
>  I made a small openbsd image to send you, but it works perfectly with
>  your g2ldr so there's no point in sending it :o)  I think that problem
>  is not worth your time or mine.

BTW, how big is your ufs partition ? I have tested FreeBSD 6.3, NetBSD
4.0 and OpenBSD 4.2 in a 1G virtual disk, they all seems ok, perhaps
if the disk is larger, the problem would occur.

-- 
Bean


