Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LAO0Q-0007yA-2p
	for mharc-grub-devel@gnu.org; Wed, 10 Dec 2008 07:17:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LAO0O-0007xs-9j
	for grub-devel@gnu.org; Wed, 10 Dec 2008 07:17:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LAO0L-0007xP-DQ
	for grub-devel@gnu.org; Wed, 10 Dec 2008 07:17:26 -0500
Received: from [199.232.76.173] (port=34837 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LAO0L-0007xM-4d
	for grub-devel@gnu.org; Wed, 10 Dec 2008 07:17:25 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:46546)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LAO0K-0001So-AC
	for grub-devel@gnu.org; Wed, 10 Dec 2008 07:17:25 -0500
Received: by bwz5 with SMTP id 5so609905bwz.18
	for <grub-devel@gnu.org>; Wed, 10 Dec 2008 04:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=Edpc4t3YAWt0mXxRsWOpZGHxLpf0KiNNTiNSkYpXj10=;
	b=VeFOruzSqd94psa8uo4P540Vx1LPtLHBx/1c4Gm52Cs0hwEfZvg2rJqr0MBmoYh+Ee
	K2wCl2I/36cX1yk7u6PmC7X2pc5//Gu0Wm/LYidqrP+ap9AVPdW9KK8Z04X+HFnM2aEe
	XjwnmX7LhTeSBtpyQ67Vjfxagpp9rnr6Mp51o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=OkGJDIzIYFFervOdWBv+sy2dDkgyoDKBA4aRf6UkHziTW0Ahrsw9eJhLtNn7G0OpE5
	EBlqR09g4PD8vV26GY2nc158u+nTQ2EkPokwklqvbmQTkJuJI2Z/UWGr7yARVWYDcDoW
	GwHblwyoh20pclDiZePaOeMZp8z/SwWVq7eVw=
Received: by 10.181.223.2 with SMTP id a2mr430970bkr.184.1228911414193;
	Wed, 10 Dec 2008 04:16:54 -0800 (PST)
Received: by 10.181.27.8 with HTTP; Wed, 10 Dec 2008 04:16:54 -0800 (PST)
Message-ID: <48f46e890812100416p4e2be781ne958523dd8de21f3@mail.gmail.com>
Date: Wed, 10 Dec 2008 23:16:54 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <493f0395.0610c00a.3cf5.2ea4@mx.google.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_27369_6948503.1228911414185"
References: <493f0395.0610c00a.3cf5.2ea4@mx.google.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 on efi32 - Apple Mac Mini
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
X-List-Received-Date: Wed, 10 Dec 2008 12:17:28 -0000

------=_Part_27369_6948503.1228911414185
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

My current preferred bootloader is SVN version 1913 grub2.efi here on an
Apple MacBook2,1. running Macosx10.4 and Ubuntu810 i386 32bit kernel (2.6.27
kernel), together with rEFIt 0.12 (but also used standalone).

The amd64 kernel loaded but failed to complete initialization.

Glad to know grub.efi still runs on the mini.

To date I have not seen any reports of running on later MacBook versions.
and the apple efi refused to load grub.efi on a macbook3,1. I have been
trying to get Ubuntu forum people to test on other macs.

I can comment on some of the issues  mentioned.

The rEFIt blesser resets to bless rEFIt on exit from Macosx.
The explanation for this is on the rEFIt site.

rEFIt has a case problem. The efi directory, containing grub.efi and
refit.efi, needs to be upper case 'EFI' not 'efi', rEFIt confuses the case
in the prefix passed to grub, hence loss of the grub.cfg menu.

The failure to boot legacy bios may be associated with loss of MBR sector
partitioning table (happens with the ubuntu linux parted partitioner for
GPT/MBR disks). Check by a hexdump of the MBR sector.

I can't get grub.efi to load rEFIt using chainloader, but I don't want to do
that.

I find considerable advantage over grub-pc is separate installation, off the
linuix file system, and off the disk MBR sector, plus external drive
bootability. Requirement to disable accelerated graphics is a stopper for
some people. Pity it doesn't work on more macs.

Peter Cros

>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_27369_6948503.1228911414185
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

My current preferred bootloader is SVN version 1913 grub2.efi here on an Apple MacBook2,1. running Macosx10.4 and Ubuntu810 i386 32bit kernel (2.6.27 kernel), together with rEFIt 0.12 (but also used standalone).<br><br>The amd64 kernel loaded but failed to complete initialization.<br>
<br>Glad to know grub.efi still runs on the mini.<br><br>To date I have not seen any reports of running on later MacBook versions.<br>and the apple efi refused to load grub.efi on a macbook3,1. I have been trying to get Ubuntu forum people to test on other macs. <br>
<br>I can comment on some of the issues&nbsp; mentioned.<br><br>The rEFIt blesser resets to bless rEFIt on exit from Macosx.<br>The explanation for this is on the rEFIt site.<br><br>rEFIt has a case problem. The efi directory, containing grub.efi and refit.efi, needs to be upper case &#39;EFI&#39; not &#39;efi&#39;, rEFIt confuses the case in the prefix passed to grub, hence loss of the grub.cfg menu.<br>
<br>The failure to boot legacy bios may be associated with loss of MBR sector partitioning table (happens with the ubuntu linux parted partitioner for GPT/MBR disks). Check by a hexdump of the MBR sector. <br><br>I can&#39;t get grub.efi to load rEFIt using chainloader, but I don&#39;t want to do that.<br>
<br>I find considerable advantage over grub-pc is separate installation, off the linuix file system, and off the disk MBR sector, plus external drive bootability. Requirement to disable accelerated graphics is a stopper for some people. Pity it doesn&#39;t work on more macs.<br>
<br>Peter Cros<br><div class="gmail_quote"><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div><div class="Wj3C7c"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

------=_Part_27369_6948503.1228911414185--


