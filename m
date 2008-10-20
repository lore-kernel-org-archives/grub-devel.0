Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ks0Ud-0002BB-CM
	for mharc-grub-devel@gnu.org; Mon, 20 Oct 2008 15:32:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ks0Ub-0002AZ-IL
	for grub-devel@gnu.org; Mon, 20 Oct 2008 15:32:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ks0UZ-00029s-6i
	for grub-devel@gnu.org; Mon, 20 Oct 2008 15:32:41 -0400
Received: from [199.232.76.173] (port=49862 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ks0UZ-00029m-0s
	for grub-devel@gnu.org; Mon, 20 Oct 2008 15:32:39 -0400
Received: from e1.ny.us.ibm.com ([32.97.182.141]:54076)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <hollisb@us.ibm.com>) id 1Ks0UY-0001mO-ED
	for grub-devel@gnu.org; Mon, 20 Oct 2008 15:32:38 -0400
Received: from d01relay04.pok.ibm.com (d01relay04.pok.ibm.com [9.56.227.236])
	by e1.ny.us.ibm.com (8.13.8/8.13.8) with ESMTP id m9KJWaPq007943
	for <grub-devel@gnu.org>; Mon, 20 Oct 2008 15:32:36 -0400
Received: from d01av04.pok.ibm.com (d01av04.pok.ibm.com [9.56.224.64])
	by d01relay04.pok.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	m9KJWals058854
	for <grub-devel@gnu.org>; Mon, 20 Oct 2008 15:32:36 -0400
Received: from d01av04.pok.ibm.com (loopback [127.0.0.1])
	by d01av04.pok.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	m9KJWax4002270
	for <grub-devel@gnu.org>; Mon, 20 Oct 2008 15:32:36 -0400
Received: from [9.53.41.42] (slate.austin.ibm.com [9.53.41.42])
	by d01av04.pok.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	m9KJWaCc002217; Mon, 20 Oct 2008 15:32:36 -0400
From: Hollis Blanchard <hollisb@us.ibm.com>
To: Manoel <mrabran@linux.vnet.ibm.com>
In-Reply-To: <1224530301.17376.47.camel@manoel-laptop>
References: <1224530301.17376.47.camel@manoel-laptop>
Content-Type: text/plain; charset=utf-8
Organization: IBM Linux Technology Center
Date: Mon, 20 Oct 2008 14:32:34 -0500
Message-Id: <1224531154.15647.48.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by e1.ny.us.ibm.com id
	m9KJWaPq007943
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Cc: grub-devel@gnu.org,
	Carlos Roberto do Nascimento Costa <crncosta@linux.vnet.ibm.com>
Subject: Re: PPC64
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
X-List-Received-Date: Mon, 20 Oct 2008 19:32:41 -0000

On Mon, 2008-10-20 at 17:18 -0200, Manoel wrote:
>=20
> I'm working in a project to use grub2 to boot some ppc machines(p6 , p5
> and so on) and we had some difficulties with a grub modules problem.
> Grub fails to load modules.
>=20
> When debugging I noted that grub try to find the headerinfo modules
> struc (which is identified by the magic number 0x676d696d) in the
> address 0x2d000 (_end + gap aligned in 4k blocks).
> but this address does not contains the headerinfo.
>=20
> So i altered the source code such as the memory is searched to find the
> magic number. It is then found at address 0x38f4c and then grub find
> some modules (but fails after) has showed in attachment grub2.txt.

...
../kern/dl.c:527: module at 0x3e0dc, size 0xc9c
../kern/dl.c:556: relocating to 0x28720
../kern/dl.c:513: flushing 0x4 bytes at 0x28190
../kern/dl.c:513: flushing 0x14 bytes at 0x281d0
../kern/dl.c:513: flushing 0x68 bytes at 0x28220
../kern/dl.c:513: flushing 0x410 bytes at 0x282c0
../kern/dl.c:570: module name: amiga
../kern/dl.c:571: init function: 0x282c0
../kern/dl.c:527: module at 0x3ed84, size 0xe28
../kern/dl.c:556: relocating to 0x280a0
../kern/dl.c:513: flushing 0x4 bytes at 0x27a30
../kern/dl.c:513: flushing 0x14 bytes at 0x27a70
../kern/dl.c:513: flushing 0xfc bytes at 0x27ac0
../kern/dl.c:513: flushing 0x458 bytes at 0x27bf0
../kern/dl.c:570: module name: apple
../kern/dl.c:571: init function: 0x27bf0
../kern/dl.c:527: module at 0x3fbb8, size 0xeca4
../kern/dl.c:556: relocating to 0x27940

Notice how much larger that last module is than the ones before it.
That's a bit suspicious... do you have any modules that size?

> that address calculation led me to believe that I can tell where the
> struct will be on memory based in its place in the binary.
>=20
> I also noted that basemod ( indicates where the modules sections begin)
> used by grub_mkelfimage is the same calculated by grub (_end + GAP). bu=
t
> it seems to not store it on the necessary address.
>=20
> using hexedit I could see that in the address 0xCC98 (in the file
> generated by grub_mkelfimage) is stored the struct header info.

Well, hmm. Given the readelf output below, file offset 0xcc98 should be
loaded right at 0x2d000. Since you can see the magic number there
(correct?), I can't explain why the ELF loaded places it at 0x38f4c.

Can you report what memory firmware is using on this system? IIRC you
can decode it from the "available" properties in the memory nodes.

> so in resume.
>=20
> address where grub tries to find the header 0x2d000.
> address where it is actually stored  0x38f4c.
> address where it is in the generated file 0xCC98.
>=20
> So my doubts are:
> How this address calculation works?
> How can I know where the struct will be in memory based in its address
> in the binary?
> It really works or only in some old OpenFirmare version?
>=20
>=20
> I followed the wiki tutorial in the process. =20
>=20
> That is the exit of the command: "readelf -l" (binary + modules):
>=20
> Elf file type is EXEC (Executable file)
> Entry point 0x10000
> There are 4 program headers, starting at offset 52
>=20
> Program Headers:
>  Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Alig=
n
>  LOAD           0x0000b4 0x00010000 0x00010000 0x0cbe4 0x14098 RWE 0x10
>  GNU_STACK      0x00cc98 0x00000000 0x00000000 0x00000 0x00000 RWE 0x4
>  LOAD           0x00cc98 0x0002d000 0x0002d000 0x5c1c8 0x5c1c8 RWE 0x4
>  NOTE           0x068e60 0x00000000 0x00000000 0x0002c 0x00000 R   0x4
>=20
>=20
> the exit of "readelf -a" is showed in attachment readelf.txt
>=20
> =EF=BB=BFIf you could help me, I will appreciate it. Thanks in advance!
> Best regards.
> Abranches, Manoel R.


--=20
Hollis Blanchard
IBM Linux Technology Center



