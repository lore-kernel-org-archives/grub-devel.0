Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KrvDI-0003OL-IS
	for mharc-grub-devel@gnu.org; Mon, 20 Oct 2008 09:54:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KrvDG-0003Lp-8p
	for grub-devel@gnu.org; Mon, 20 Oct 2008 09:54:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KrvDF-0003L1-Hy
	for grub-devel@gnu.org; Mon, 20 Oct 2008 09:54:25 -0400
Received: from [199.232.76.173] (port=59119 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KrvDF-0003Ky-F3
	for grub-devel@gnu.org; Mon, 20 Oct 2008 09:54:25 -0400
Received: from qb-out-1314.google.com ([72.14.204.173]:6752)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <k.007don@gmail.com>) id 1KrvDF-0003KG-24
	for grub-devel@gnu.org; Mon, 20 Oct 2008 09:54:25 -0400
Received: by qb-out-1314.google.com with SMTP id f16so1679601qba.30
	for <grub-devel@gnu.org>; Mon, 20 Oct 2008 06:54:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=/ZsLG15ePYj4eF6Q2ToEAeQICYN2wps2WVV46+20jps=;
	b=p0ddXECnMyn98cKeUQXU9t3PLd/M5FT2XMSOSks2AV4N2gIX3FjtQmXiPWFFdxeblb
	Wu5LBlaAbCkufeNY5w+IHRbeUfP9W3RP38BRlCIwryOrty+TqQJHa7wHos59+HA/o/lq
	thmjg8QyBvsqKOcAvz24jg+ZSEHSqBI+Ne7aY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=JA49KbWC4jKk7knf8ogYasnQpkOD/MnUuZHLYyYzSgi6xnKi8HZrSyN+dnyk42QGiQ
	+n6Ez+fPR2KmizKsps5+PxjqWocXW/iN1Z9YzYTa7+3/N9NcuTv3HFQwwArQ1Ibi/N7A
	8Uw6bNwqetSLYFwTVS+xnDwV/Wj1KVVmatV1w=
Received: by 10.140.201.8 with SMTP id y8mr4830800rvf.148.1224510863315;
	Mon, 20 Oct 2008 06:54:23 -0700 (PDT)
Received: by 10.140.148.21 with HTTP; Mon, 20 Oct 2008 06:54:23 -0700 (PDT)
Message-ID: <8753f9c00810200654i57c2dce2vf2bbcb601258e356@mail.gmail.com>
Date: Mon, 20 Oct 2008 19:24:23 +0530
From: "Donn Khanna" <k.007don@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <8753f9c00810200649g13ed59e9k47b3bedefab46f3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_69146_13174251.1224510863326"
References: <8753f9c00810200649g13ed59e9k47b3bedefab46f3@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Fwd: Boot Problem in Grub 1.92 ?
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
X-List-Received-Date: Mon, 20 Oct 2008 13:54:26 -0000

------=_Part_69146_13174251.1224510863326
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

------=_Part_69146_13174251.1224510863326
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr"><div class="gmail_quote">I have Now Successfully installed grub version 1.96 and there&#39;s also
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
</div><br></div>

------=_Part_69146_13174251.1224510863326--


