Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KrvfS-0004eq-1l
	for mharc-grub-devel@gnu.org; Mon, 20 Oct 2008 10:23:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KrvfQ-0004el-AZ
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:23:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KrvfN-0004e4-Q2
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:23:30 -0400
Received: from [199.232.76.173] (port=41341 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KrvfN-0004e1-Ix
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:23:29 -0400
Received: from po-out-1718.google.com ([72.14.252.155]:50114)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <k.007don@gmail.com>) id 1KrvfN-0002YD-Gq
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:23:29 -0400
Received: by po-out-1718.google.com with SMTP id y22so2381113pof.1
	for <grub-devel@gnu.org>; Mon, 20 Oct 2008 07:23:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=G/aSsAL5lgRrfcGMH4eVjX8yfpPybtfvTCj7O+E1qwY=;
	b=hShbpd0zODvOdwNsHp5EHpjXfcK48RI1g1oxp9vstHhizZ68Z+6p+eRzAUlwdLwVg5
	r9ZzJoxLTKZVkfiVmdet2uG0JNaueDhJWfOGKTc/yciAIY75+5F+usxthQIGlRIr6Ec+
	JtFVT1YRYNScC4R8IGPOupye/mbC5xgfmkDC4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=sfNlMDonpw5rGqS2lO6fv2M69exqXpBXEWGnGVLQ0gXz9uOFI/G3vUAXx1BwBR2isP
	hipzi3A8b/hJizIT6/GfGiUmT3mpdZGhcNwqYnFG51lQwUlDoiYwia5w2ULPFDvBABXz
	dcaHbwWvbxBGJHUiy5TbUM4sNbTjqwFKu/APQ=
Received: by 10.141.52.5 with SMTP id e5mr4854067rvk.125.1224512606780;
	Mon, 20 Oct 2008 07:23:26 -0700 (PDT)
Received: by 10.140.148.21 with HTTP; Mon, 20 Oct 2008 07:23:26 -0700 (PDT)
Message-ID: <8753f9c00810200723g17a956ddk8256fdf633ad7872@mail.gmail.com>
Date: Mon, 20 Oct 2008 19:53:26 +0530
From: "Donn Khanna" <k.007don@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_69512_17616215.1224512606869"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Fwd: Boot Problem in Grub 1.96 ?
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
X-List-Received-Date: Mon, 20 Oct 2008 14:23:33 -0000

------=_Part_69512_17616215.1224512606869
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I have Now Successfully installed grub version 1.96 and there's also the
menu like in 0.97 to boot. I got this menu after running update-grub
command. Now I updated the grub.cfg (similar to grub.conf in v 0.97) as per
rules in the official documentation website:

http://grub.enbug.org/grub.cfg
http://grub.enbug.org/TestingOnX86
http://grub.enbug.org/TestingOnEFI

All of these web sites are in:
http://grub.enbug.org/

The main purpose of loading grub 1.96 is hfs+ file system support. this
support was added in v 1.92
I want a triple OS Booting (fedora 9, Mac OS X leopard, vista). All of my
OS's are installed in different drives. Mac OS X is installed in hfs+ file
system while vista in NTFS.

After updating the grub.cfg file, it gives the following errors:
For Mac OS X:
error: Invalid signature

For Vista:
error: read write error

in grub 0.97, it was unable to mount hfs+ file system and I was getting 2
OS. Now in grub 1.96, there's only fedora showing and I am able to boot only
1 OS.It is showing every item in the boot menu, it displays these errors
when I press the enter button to boot the respective OS.
Please Help.

-- 
Rohit Gupta.

------=_Part_69512_17616215.1224512606869
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr"><div class="gmail_quote"><div><div class="gmail_quote">I have Now Successfully installed grub version 1.96 and there&#39;s also
the menu like in 0.97 to boot. I got this menu after running
update-grub command. Now I updated the grub.cfg (similar to grub.conf
in v 0.97) as per rules in the official documentation website:<br><div dir="ltr">

<br>

<a href="http://grub.enbug.org/grub.cfg" target="_blank">http://grub.enbug.org/grub.cfg</a><br>

<a href="http://grub.enbug.org/TestingOnX86" target="_blank">http://grub.enbug.org/TestingOnX86</a><br>

<a href="http://grub.enbug.org/TestingOnEFI" target="_blank">http://grub.enbug.org/TestingOnEFI</a><br>

<br>

All of these web sites are in:<br>

<a href="http://grub.enbug.org/" target="_blank">http://grub.enbug.org/</a><br>

<br>

The main purpose of loading grub 1.96 is hfs+ file system support. this support was added in v 1.92 <br>

I want a triple OS Booting (fedora 9, Mac OS X leopard, vista). All of
my OS&#39;s are installed in different drives. Mac OS X is installed in
hfs+ file system while vista in NTFS.<br>

<br>

After updating the grub.cfg file, it gives the following errors:<br>

For Mac OS X:<br>

error: Invalid signature<br>

<br>

For Vista:<br>

error: read write error<br>

<br>
 in grub 0.97, it was unable to mount hfs+ file system and I was
getting
2 OS. Now in grub 1.96, there&#39;s only fedora showing and I am able to
boot only 1 OS.It is showing every item in the boot menu, it displays
these errors when I press the enter button to boot the respective OS.<br>

Please Help.<br clear="all"><br>-- <br>Rohit Gupta.<br>
</div>
</div><div class="Wj3C7c"><div dir="ltr"><br></div>
</div></div></div><br></div>

------=_Part_69512_17616215.1224512606869--


