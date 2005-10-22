Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETP74-00009U-KL
	for mharc-grub-devel@gnu.org; Sat, 22 Oct 2005 15:33:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETP73-00009P-KV
	for grub-devel@gnu.org; Sat, 22 Oct 2005 15:33:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETP73-00009D-5G
	for grub-devel@gnu.org; Sat, 22 Oct 2005 15:33:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETP73-00009A-3C
	for grub-devel@gnu.org; Sat, 22 Oct 2005 15:33:05 -0400
Received: from [72.14.204.202] (helo=qproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ETP73-0005L9-0i
	for grub-devel@gnu.org; Sat, 22 Oct 2005 15:33:05 -0400
Received: by qproxy.gmail.com with SMTP id c12so83101qbc
	for <grub-devel@gnu.org>; Sat, 22 Oct 2005 12:33:03 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=QRSqFO5njKNivy2YAC0SIU9BXb45UAhxxlBYIM+KRAipfmm5zX2euTQGrFXYxaFnNpHsOARvmF21FjuFKGFN5PDE7c8J+KZSI2FtXSSEoLZNvf5APylUpw0/rdx4V1vZw4sBTJKa1g7JZFeL1CA90gSMAhcQspZNfO/dF8E45gA=
Received: by 10.65.153.2 with SMTP id f2mr2433115qbo;
	Sat, 22 Oct 2005 12:33:03 -0700 (PDT)
Received: by 10.64.150.7 with HTTP; Sat, 22 Oct 2005 12:33:03 -0700 (PDT)
Message-ID: <9a9e5ab90510221233o536e69bhb0cddc9e7f20d576@mail.gmail.com>
Date: Sun, 23 Oct 2005 01:03:03 +0530
From: Nilesh Agrawal <nilesh.agrawal@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: pxegrub/nbgrub default config file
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
X-List-Received-Date: Sat, 22 Oct 2005 19:33:05 -0000

Hi all,
I am trying to boot multiple diskless clients using pxegrub/nbgrub.
I want to have a different config files for different clients.
Now, i have tried specifying

option space netboot;
option netboot.grub-menu code 150 =3D text;
option netboot.grub-menu "(nd)/tftpboot/menu.lst";

in the dhcp.conf file, but pxegrub is still tring to load the default
file /boot/grub/menu.lst

i dont want to compile the pxegrub/nbgrub separately for each client
(with config file inbuilt).
even if i have to do so, is there a simple way of specifying the
config file path during compile time.

thanks in advance,
nilesh




--
And ye shall know the truth (source) and the truth shall set you free.


