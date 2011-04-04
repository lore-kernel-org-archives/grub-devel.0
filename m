Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q6ptK-0001l1-Pj
	for mharc-grub-devel@gnu.org; Mon, 04 Apr 2011 15:56:50 -0400
Received: from [140.186.70.92] (port=56835 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q6ptI-0001gT-3s
	for grub-devel@gnu.org; Mon, 04 Apr 2011 15:56:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alfaomega08@gmail.com>) id 1Q6ptH-0002sa-1Q
	for grub-devel@gnu.org; Mon, 04 Apr 2011 15:56:47 -0400
Received: from mail-vx0-f169.google.com ([209.85.220.169]:42040)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alfaomega08@gmail.com>) id 1Q6ptG-0002sJ-VJ
	for grub-devel@gnu.org; Mon, 04 Apr 2011 15:56:46 -0400
Received: by vxk20 with SMTP id 20so5737962vxk.0
	for <grub-devel@gnu.org>; Mon, 04 Apr 2011 12:56:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=soaY/RAAgRARpqR724EaCJL5DhsQTCECWZvxLaDWgoE=;
	b=iYSBZeATfXtaC5tH7jYgawJuVxZmy+0tKwwA7+OYqlaOeyi5IpVSeHvLdkdefFlYdU
	KrEqyV1tNAOVjjQ3tQfTKjzhlZBv50cpIpu7Vtb3tsq2vdytaTwodLvC4V8S7DRYGlqO
	ZBb726ePE5fD99ELpaP8u8gBduWwMETgTo9hs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=tdGl67KmcVMiy01MJ1+JTd1PyhErZET1zf4iyJEQf+BEAvyVoizS30g/44Srd7FoKg
	QkYtVuqVj4uWtJ6lMVb7kkz2LHaPg7y0PAakMJqOBWNpqxfNrm5r3uMWVhjXQiSA6OVu
	gCF7MfyiDTgYQR1Zn83+IWd1vMj5PDGvZxPh0=
MIME-Version: 1.0
Received: by 10.220.128.29 with SMTP id i29mr1489712vcs.74.1301947005863; Mon,
	04 Apr 2011 12:56:45 -0700 (PDT)
Received: by 10.220.199.2 with HTTP; Mon, 4 Apr 2011 12:56:45 -0700 (PDT)
Date: Mon, 4 Apr 2011 21:56:45 +0200
Message-ID: <BANLkTimHr3O19ouMFqOu52WYkKoNuC+Nzw@mail.gmail.com>
From: AlfaOmega08 <alfaomega08@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001636c5b9f5cd058b04a01d284b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.169
Subject: Proposals for multiboot2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 04 Apr 2011 19:56:49 -0000

--001636c5b9f5cd058b04a01d284b
Content-Type: text/plain; charset=ISO-8859-1

I have suggestions on same features that should be added to multiboot2. It
would be great if a multiboot2 compliant loaded passed tags like:
* Address of ACPI tables (RSDT, or even better: RSDT, DSDT, and MADT) if
available
* Address of SMBIOS tables
* Address of MP Tables (to be used if the OS isn't able to parse the MADR)
* Address of the UEFI structure passed to the loader image.
* A list of the PCI devices with all them characteristics (well, I know pci
enumeration is time consuming but this has to be done first or later either
by the loader or the os... so why postpone? At least make this optional so
that the OS can say "don't do that. I wont use them")
* A nice list of HD, CD/DVD, Floppy devices (quite hard too)

If all of these were implemented it would make the development of operating
system a LOT easier (both for hobby OSes, and for big OSes)

Any other suggestion?

--001636c5b9f5cd058b04a01d284b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I have suggestions on same features that should be added to multiboot2. It =
would be great if a multiboot2 compliant loaded passed tags like:<br>* Addr=
ess of ACPI tables (RSDT, or even better: RSDT, DSDT, and MADT) if availabl=
e<br>
* Address of SMBIOS tables<br>* Address of MP Tables (to be used if the OS =
isn&#39;t able to parse the MADR)<br>* Address of the UEFI structure passed=
 to the loader image.<br>* A list of the PCI devices with all them characte=
ristics (well, I know pci enumeration is time consuming but this has to be =
done first or later either by the loader or the os... so why postpone? At l=
east make this optional so that the OS can say &quot;don&#39;t do that. I w=
ont use them&quot;)<br>
* A nice list of HD, CD/DVD, Floppy devices (quite hard too)<br><br>If all =
of these were implemented it would make the development of operating system=
 a LOT easier (both for hobby OSes, and for big OSes)<br><br>Any other sugg=
estion?<br>

--001636c5b9f5cd058b04a01d284b--

