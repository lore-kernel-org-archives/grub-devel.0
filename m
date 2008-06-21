Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KA8kx-00069J-FQ
	for mharc-grub-devel@gnu.org; Sat, 21 Jun 2008 15:28:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KA8kv-00068U-UG
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:28:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KA8ku-00067w-89
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:28:13 -0400
Received: from [199.232.76.173] (port=49103 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KA8kt-00067p-V0
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:28:11 -0400
Received: from rv-out-0708.google.com ([209.85.198.242]:50935)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bram.diederik@gmail.com>) id 1KA8kt-0005Z5-Ic
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:28:11 -0400
Received: by rv-out-0708.google.com with SMTP id k29so8377868rvb.6
	for <grub-devel@gnu.org>; Sat, 21 Jun 2008 12:28:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=IZ9HqEhaR+qV20QUcC0TauMF+8tFglz+p8QHKlaFeek=;
	b=Q8yAvUExoN6jyjDyPtzfYUrYj/sPNwmRBNYqP+pGZSmkoB1rTmJ+OfFnKXB2mzk9ej
	+Rt2feTJBHk+F48YFTYuDc8sPAOAnB+7iL51mhJHyB6rPOFixqvsp2+jPASF06crM6ii
	9XofPRIH5xPuf6Qh/HQ0jY8/dvqcJQdeaN2qw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=C2vKX3j0trR6P7vW4yXDrd1sCdTCB6dY+0RRa+Tw4WprkE6L8f7jnOBKGyRA08KTZW
	n9EH2k8xDZgrifr34hqz/cQ3tPxm1ujqg5ufqibuQZ8vWMMTsCpf8skhsnRAZHRDxKl3
	olnTeDDMfDuSWLxai/D6IneEl7tKniE9VSsiw=
Received: by 10.140.166.21 with SMTP id o21mr9795953rve.254.1214076490781;
	Sat, 21 Jun 2008 12:28:10 -0700 (PDT)
Received: by 10.151.48.15 with HTTP; Sat, 21 Jun 2008 12:28:10 -0700 (PDT)
Message-ID: <f72b9560806211228p3ea6dd32oe8f7f8008ce3a3fd@mail.gmail.com>
Date: Sat, 21 Jun 2008 21:28:10 +0200
From: "Bram Diederik" <bram.diederik@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: gfxmode 640 x 480 is smaller then the help list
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
X-List-Received-Date: Sat, 21 Jun 2008 19:28:14 -0000

the gfxmode=640 x 480 is Smaller then the help list.
It looks like the width of the help is just to long, (perhaps one or two chars)
After every row of help commands there is a empty row,
doubling up the needed rows. pushing the upper rows out of the console.

It seems Nvidia (8400GS) has a additional problem.  pci-e
grub pauses after every width wrap in the console. limiting good cli usage
the latter is no issue on the intel ich9 (internal)

grub.conf:
### BEGIN /etc/grub.d/00_header ###
set default=0
set timeout=5
set root=(hd0,5)
if font /share/grub/unicode.pff ; then
  set gfxmode=640x480
  insmod gfxterm
  insmod vbe
  terminal gfxterm
fi
### END /etc/grub.d/00_header ###


