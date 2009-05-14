Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4Sbn-0000aM-0u
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 00:31:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4Sbl-0000a9-4w
	for grub-devel@gnu.org; Thu, 14 May 2009 00:31:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4Sbk-0000Zq-HA
	for grub-devel@gnu.org; Thu, 14 May 2009 00:31:48 -0400
Received: from [199.232.76.173] (port=52961 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4Sbk-0000Zn-AG
	for grub-devel@gnu.org; Thu, 14 May 2009 00:31:48 -0400
Received: from qw-out-1920.google.com ([74.125.92.146]:25808)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1M4Sbj-0000lH-VF
	for grub-devel@gnu.org; Thu, 14 May 2009 00:31:48 -0400
Received: by qw-out-1920.google.com with SMTP id 4so758598qwk.24
	for <grub-devel@gnu.org>; Wed, 13 May 2009 21:31:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=YNnAHG74OpTs/K1/Um3Ap435A4VNZOOp+t4pukQLPzU=;
	b=lNjqM32FdEu+65VRNnJoyPgr3D7lEBkrE9Iqcz5uucf0WZ/KPEMcuEA8rRRgK4ZOii
	Knrm2Dh0E6zFaebgBPqXUmfdhF0X0M7gDN7XvUs2uNg/1UOa4FTJdKV26j7XF9N867TG
	B4cnUQ485ccCaBcewQgU6irLpLAvzTUP6GNTs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=tkHapNHTiTvkdUIboojyiSSLRnafRGEFYJxreC3QgHojYHxvkZglndH/PFeD3MtTY0
	TIX0WRD64iiwFTkh7wtISlWp6L0jGhlxnqFEaTk4oNOmSegZsvwZ2cTECGL9odrfhBJl
	ilaiVVt93uGnurXGRNxzinfQCpGlXyR0XEmSY=
MIME-Version: 1.0
Received: by 10.220.73.9 with SMTP id o9mr2564894vcj.41.1242275506853; Wed, 13 
	May 2009 21:31:46 -0700 (PDT)
In-Reply-To: <4A0AE8BE.9010103@ed.ac.uk>
References: <4A0AE8BE.9010103@ed.ac.uk>
Date: Thu, 14 May 2009 14:31:46 +1000
Message-ID: <48f46e890905132131j6f963fb5ifd4a0e8b4419585b@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636284e684c9a800469d7ce36
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 and fat efi files on latest Apples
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
X-List-Received-Date: Thu, 14 May 2009 04:31:49 -0000

--001636284e684c9a800469d7ce36
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

Thanks for the idea, here fat grub.efi tested ok on imac8,1 (64) and
MacBook2,1 (32), using working grub32.efi and grub64.efi with their
preloaded modules.

 ./fatglue.py grub2202f.efi grub2202-32.efi grub2202-64.efi

compile and fatglue were all done in OSX10.5.6.

Debian sid 2.6.29.1-amd64 boots for me on imac8,1 using

menuentry "sid amd64 fbdev sda9" {
fakebios
root=hd0,9
linux /vmlinuz root=/dev/sda9 video=efifb noefi
initrd /initrd.img
}


On Thu, May 14, 2009 at 1:35 AM, James Jarvis <James.Jarvis@ed.ac.uk> wrote:

> Newbie post but hopefully I will be providing some useful data rather than
> merely questions...
>
> I have been using the svn trunk over the last few days with some success
> compiling 32 and 64 bit EFI grub and creating a dual architecture grub.efi
> from the results that seems to work on hard disk on newer and older Apple
> Intel Macs. I use the fatglue.py python script from refit to make the fat
> grub.efi. Not sure if anyone else is doing anything similar...
>
> I have observed that fat modules don't work - need to use grub-mkimage to
> insert all the required modules.
>
> Another interesting observation (not really grub but maybe worth comment)
> is that using a Linux 2.6.29.2 kernel and initrd on the newer macs in efi
> mode boot (uses framebuffer console) works up until the insertion of
> modules. It appears that some modules do insert and other don't. The same
> kernel and initrd booted in "legacy mode" (after a call to fakebios) boots
> fine.
>
> Finally, the reboot call from linux on the iMac 9,1 hangs - possibly an
> issue with fakebios??? If the output of grub-dumpbios is any use let me
> know...
>
> Models tested (all intel)
>
> macmini
> iMac 4,1 requires ia32 or "fat"  grub.efi
> iMac 8,1 requires x86_64 or "fat"  grub.efi
> iMac 9,1 requires x86_64 or "fat"  grub.efi
>
> James
>
>
>
>
>
>
>
>
> --
> The University of Edinburgh is a charitable body, registered in
> Scotland, with registration number SC005336.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--001636284e684c9a800469d7ce36
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div>Hi,</div><div><br></div><div>Thanks for the idea, here fat grub.efi te=
sted ok on imac8,1 (64) and MacBook2,1 (32), using working grub32.efi and g=
rub64.efi with their preloaded modules.</div><div><br></div><div>=A0./fatgl=
ue.py grub2202f.efi grub2202-32.efi grub2202-64.efi</div>
<div><br></div><div>compile and fatglue were all done in OSX10.5.6.</div><d=
iv><br></div><div>Debian sid 2.6.29.1-amd64 boots for me on imac8,1 using</=
div><div><br></div><div>menuentry &quot;sid amd64 fbdev sda9&quot; {</div>
<div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>fakeb=
ios</div><div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	</s=
pan>root=3Dhd0,9</div><div><span class=3D"Apple-tab-span" style=3D"white-sp=
ace:pre">	</span>linux /vmlinuz root=3D/dev/sda9 video=3Defifb noefi</div>
<div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>initr=
d /initrd.img</div><div>}</div><div><br></div><br><div class=3D"gmail_quote=
">On Thu, May 14, 2009 at 1:35 AM, James Jarvis <span dir=3D"ltr">&lt;<a hr=
ef=3D"mailto:James.Jarvis@ed.ac.uk">James.Jarvis@ed.ac.uk</a>&gt;</span> wr=
ote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;">Newbie post but hopefully I will be providi=
ng some useful data rather than merely questions...<br>
<br>
I have been using the svn trunk over the last few days with some success co=
mpiling 32 and 64 bit EFI grub and creating a dual architecture grub.efi fr=
om the results that seems to work on hard disk on newer and older Apple Int=
el Macs. I use the fatglue.py python script from refit to make the fat grub=
.efi. Not sure if anyone else is doing anything similar...<br>

<br>
I have observed that fat modules don&#39;t work - need to use grub-mkimage =
to insert all the required modules.<br>
<br>
Another interesting observation (not really grub but maybe worth comment) i=
s that using a Linux 2.6.29.2 kernel and initrd on the newer macs in efi mo=
de boot (uses framebuffer console) works up until the insertion of modules.=
 It appears that some modules do insert and other don&#39;t. The same kerne=
l and initrd booted in &quot;legacy mode&quot; (after a call to fakebios) b=
oots fine.<br>

<br>
Finally, the reboot call from linux on the iMac 9,1 hangs - possibly an iss=
ue with fakebios??? If the output of grub-dumpbios is any use let me know..=
.<br>
<br>
Models tested (all intel)<br>
<br>
macmini<br>
iMac 4,1 requires ia32 or &quot;fat&quot; =A0grub.efi<br>
iMac 8,1 requires x86_64 or &quot;fat&quot; =A0grub.efi<br>
iMac 9,1 requires x86_64 or &quot;fat&quot; =A0grub.efi<br>
<br>
James<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
-- <br>
The University of Edinburgh is a charitable body, registered in<br>
Scotland, with registration number SC005336.<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><br>

--001636284e684c9a800469d7ce36--


