Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7NoV-0002hj-LD
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 01:33:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7NoR-0002g5-VY
	for grub-devel@gnu.org; Mon, 09 Nov 2009 01:33:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7NoN-0002et-GX
	for grub-devel@gnu.org; Mon, 09 Nov 2009 01:33:15 -0500
Received: from [199.232.76.173] (port=47045 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7NoN-0002eo-At
	for grub-devel@gnu.org; Mon, 09 Nov 2009 01:33:11 -0500
Received: from col0-omc3-s7.col0.hotmail.com ([65.55.34.145]:48492)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <paaguti@hotmail.com>) id 1N7NoM-0001iP-Ux
	for grub-devel@gnu.org; Mon, 09 Nov 2009 01:33:11 -0500
Received: from COL111-W7 ([65.55.34.135]) by col0-omc3-s7.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.3959); 
	Sun, 8 Nov 2009 22:33:09 -0800
Message-ID: <COL111-W7CC5180D56A9E9C93E6DCB0AC0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_9ce01778-8c60-46f5-add9-e76124a73686_"
X-Originating-IP: [83.61.165.17]
From: Pedro A ARANDA <paaguti@hotmail.com>
To: <grub-devel@gnu.org>
Date: Mon, 9 Nov 2009 06:33:09 +0000
Importance: Normal
MIME-Version: 1.0
X-OriginalArrivalTime: 09 Nov 2009 06:33:09.0580 (UTC)
	FILETIME=[810580C0:01CA6106]
X-detected-operating-system: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: hdparm and prefix invalidation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Nov 2009 06:33:16 -0000

--_9ce01778-8c60-46f5-add9-e76124a73686_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable


> After 'insmod ata'=2C loading of further modules typically fails because=
=20
> the drive in the 'prefix' variable is no longer valid.
> The following works for me:
>
> # Load needed modules first
> insmod hdparm
>
> # Switch to ATA driver and load ATA pass-through support
> # (this invalidates prefix)
> insmod ata_pthru
> =20
> # Turn APM off
> hdparm -B 255 (ata0)
>
> --=20
> Regards=2C
> Christian Franke

Thanks Christian :-) that works now. I now understand that the last module
I have to load is ata_pthru That's great. So currently I can turn off APM
and got rid of the clunking. Next step is to make OSX load.

I'm now using=20

insmod hfsplus
set root=3D(hd0=2C1)
multiboot /boot

I moved 'insmod hfsplus' *before* 'insmod ata_pthru' and
changed set 'root=3D(hd0=2C1)' to 'set root=3D(ata0=2C1)'

Problem seems to be that after loading ata_pthru it
has some problems with the prefix and still wants to
/boot in (hd0=2C1)

I have also tried=20

search --file --set=3Droot /boot
multiboot /boot

Thanks for any help
 		 	   		 =20
_________________________________________________________________
Windows Live: Keep your friends up to date with what you do online.
http://www.microsoft.com/middleeast/windows/windowslive/see-it-in-action/so=
cial-network-basics.aspx?ocid=3DPID23461::T:WLMTAGL:ON:WL:en-xm:SI_SB_1:092=
010=

--_9ce01778-8c60-46f5-add9-e76124a73686_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<style><!--
.hmmessage P
{
margin:0px=3B
padding:0px
}
body.hmmessage
{
font-size: 10pt=3B
font-family:Verdana
}
--></style>
</head>
<body class=3D'hmmessage'>
<pre>&gt=3B After 'insmod ata'=2C loading of further modules typically fail=
s because <br>&gt=3B the drive in the 'prefix' variable is no longer valid.=
<br>&gt=3B The following works for me:<br>&gt=3B<br>&gt=3B # Load needed mo=
dules first<br>&gt=3B insmod hdparm<br>&gt=3B<br>&gt=3B # Switch to ATA dri=
ver and load ATA pass-through support<br>&gt=3B # (this invalidates prefix)=
<br>&gt=3B insmod ata_pthru<br>&gt=3B  <br>&gt=3B # Turn APM off<br>&gt=3B =
hdparm -B 255 (ata0)<br>&gt=3B<br>&gt=3B -- <br>&gt=3B Regards=2C<br>&gt=3B=
 Christian Franke<br><br>Thanks Christian :-) that works now. I now underst=
and that the last module<br>I have to load is ata_pthru That's great. So cu=
rrently I can turn off APM<br>and got rid of the clunking. Next step is to =
make OSX load.<br><br>I'm now using <br><br>insmod hfsplus<br>set root=3D(h=
d0=2C1)<br>multiboot /boot<br><br>I moved 'insmod hfsplus' *before* 'insmod=
 ata_pthru' and<br>changed set 'root=3D(hd0=2C1)' to 'set root=3D(ata0=2C1)=
'<br><br>Problem seems to be that after loading ata_pthru it<br>has some pr=
oblems with the prefix and still wants to<br>/boot in (hd0=2C1)<br><br>I ha=
ve also tried <br><br>search --file --set=3Droot /boot<br>multiboot /boot<b=
r><br>Thanks for any help<br></pre> 		 	   		  <br /><hr />Windows Live: Ke=
ep your friends up to date <a href=3D'http://www.microsoft.com/middleeast/w=
indows/windowslive/see-it-in-action/social-network-basics.aspx?ocid=3DPID23=
461::T:WLMTAGL:ON:WL:en-xm:SI_SB_1:092010' target=3D'_new'>with what you do=
 online.</a></body>
</html>=

--_9ce01778-8c60-46f5-add9-e76124a73686_--


