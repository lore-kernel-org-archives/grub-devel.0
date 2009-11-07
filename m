Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N6aO1-0006qt-5l
	for mharc-grub-devel@gnu.org; Fri, 06 Nov 2009 20:46:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N6aNy-0006qP-7J
	for grub-devel@gnu.org; Fri, 06 Nov 2009 20:46:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N6aNs-0006px-Q7
	for grub-devel@gnu.org; Fri, 06 Nov 2009 20:46:36 -0500
Received: from [199.232.76.173] (port=40073 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N6aNs-0006pu-K8
	for grub-devel@gnu.org; Fri, 06 Nov 2009 20:46:32 -0500
Received: from mail-pz0-f192.google.com ([209.85.222.192]:33542)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nando4eva@gmail.com>) id 1N6aNs-0007BM-7D
	for grub-devel@gnu.org; Fri, 06 Nov 2009 20:46:32 -0500
Received: by pzk30 with SMTP id 30so1097134pzk.24
	for <grub-devel@gnu.org>; Fri, 06 Nov 2009 17:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=n7n1onS5X2vrCyNKCasNv65C5VTt2UqpHZn+svNPY2k=;
	b=NWdOHjhZFRTkaJXgHDNHuNbP77YP71J5g561qPGV2g9U6nOxUwMda9LSmu5vV04sJM
	VL7TQ69C5fXc0cAxiIaEm+LUBrZX5t6s+fEp53tPFHBEeOounUzaSE30rvjFAYy1g/dE
	wyI8KhnQerqMcU+anJmdpSpktKrzGyES2HcdQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=W/rug/9JdkC/XivnnaIl0cHD+7MDnYvsWAao/Z0XXdqcsQhRPtspZ/ty1PU+tOT4PS
	fBNZc4DjtnlHMlZSXs1rtdzVMmh/S3WC3PRxiWTPtGlPkZVg0vohv9FX+eTsFACkAq3Q
	jJqx20y6PHELl2BiOJ3lYwa0q6E6+HXWCMYRE=
MIME-Version: 1.0
Received: by 10.142.7.11 with SMTP id 11mr530902wfg.140.1257558390029; Fri, 06 
	Nov 2009 17:46:30 -0800 (PST)
Date: Sat, 7 Nov 2009 12:46:29 +1100
Message-ID: <4116f8730911061746n203b6a43t88e0a30c0f3cfcdd@mail.gmail.com>
From: Nando <nando4eva@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Possibility of a softfsb PLL overclocking grub2 module??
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
X-List-Received-Date: Sat, 07 Nov 2009 01:46:38 -0000

Hi,

I'm wondering if it is possible to create a PLL overclocking module to
grub2? If this is a  "questionable topic" not suited to this forum,
perhaps interested parties can perhaps chime in on the "SoftFSB OCing
4 Linux (Dev)" thread:
http://forum.notebookreview.com/showthread.php?t=3D430230 or volunteer
their time??

Windows has setfsb/softfsb/cpufsb tools but overclocking the PLL at
the bootloader level would mean faster operation for other operating
systems: Linux/Leopard/DOS, amongst others. My understanding is such a
module would require=A0incorporating code from the existing Linux code
for lfsb-0.4-1, i2c-dev/i2c-i801 driver as switch on the ICHx SMBUS
interface if the bios has disabled it.

I've encompassed the steps involved to do this as steps (1) and (2)
here:=A0 http://forum.notebookreview.com/showthread.php?p=3D5479271 . Same
link has an example of the PLL configuration registers for the
ics9lprs355 PLL as obtained from the setfsb (Windows) Diagnosis
Window. It shows how easy it would be to add any of setfsb's PLLs to
be supported by such a tool/module.

grub2 is such a great tool to do various pci-e fixups and changes
where bios facilities to do so don't exist making it perfect for such
an application. Not sure however how much of 'Linux' kernel code would
be needed to accomplish this.

Nando


