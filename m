Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CkqOL-0001QM-2B
	for mharc-grub-devel@gnu.org; Sat, 01 Jan 2005 16:02:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CkqO9-0001Ks-9R
	for grub-devel@gnu.org; Sat, 01 Jan 2005 16:02:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CkqO7-0001JT-NM
	for grub-devel@gnu.org; Sat, 01 Jan 2005 16:02:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CkqO7-0001Hw-Es
	for grub-devel@gnu.org; Sat, 01 Jan 2005 16:02:15 -0500
Received: from [209.86.89.69] (helo=smtpauth09.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CkqBK-0003ul-Gl
	for grub-devel@gnu.org; Sat, 01 Jan 2005 15:49:02 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth09.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CkqBJ-0006PW-76
	for grub-devel@gnu.org; Sat, 01 Jan 2005 15:49:01 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <A7D4F8A0-59BC-11D9-BAFD-000A95A0560C@penguinppc.org>
References: <87brceni14.fsf@marco.marco-g.com>
	<19294A70-595C-11D9-842B-000A95A0560C@penguinppc.org>
	<87acrxjqq2.fsf@marco.marco-g.com>
	<A7D4F8A0-59BC-11D9-BAFD-000A95A0560C@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-10--396187274
Message-Id: <94D2F302-5C36-11D9-96F9-000A95A0560C@penguinppc.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 1 Jan 2005 14:49:07 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79e7a30b675343d6d059875a3ecbee64cd350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: Claim on IEEE1275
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
X-List-Received-Date: Sat, 01 Jan 2005 21:02:18 -0000


--Apple-Mail-10--396187274
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

On Dec 29, 2004, at 11:11 AM, Hollis Blanchard wrote:
>
>>> There is a "real-mode?" configuration variable, but I think that just
>>> specifies OF's translation mode, independent of the client's mode 
>>> (see
>>> the IEEE1275 PowerPC and CHRP bindings). Knowing the value of that
>>> variable might be interesting but I wouldn't recommend changing it, 
>>> as
>>> Apple firmware in particular is known to die a horrible death by
>>> mucking with one of those settings (I'm pretty sure it's 
>>> "real-mode?").
>>
>> On my powerbook it is set to false, while it is set to true on the
>> pegasos.  So what do you suggest?  Using map when it is set to false?
>
> You said that both the PowerBook and the Pegasos work without the map 
> call, so if the briQ works too then I think we should use the approach 
> described above.

The briQ works without the map, and fails just like the Pegasos with it 
(which shouldn't be surprising given their firmware was written by the 
same people).

I've tested this patch (attached to prevent line-wrapping) on the briQ, 
but there's some other problem (not caused by the patch) that hangs 
after "boot". I'm not going to test Old World now, as there are some 
more fundamental problems there.

The real issue may be that Apple firmware (on your PowerBook) returns 
success when a mapping is requested for an existing translation, but 
Codegen firmware (on the briQ and Pegasos) returns an error. It would 
be interesting to re-implement the "suspend" command we talked about a 
while ago and examine the processor node's "translations" property.

-Hollis

2005-01-01  Hollis Blanchard	 <hollis@penguinppc.org>
	* boot/powerpc/ieee1275/cmain.c (cmain): Set the
	GRUB_IEEE1275_MAP_CLAIM bit in grub_ieee1275_flags.
	* include/grub/powerpc/ieee1275/ieee1275.h (GRUB_IEEE1275_MAP_CLAIM):
	New constant.
	* kern/powerpc/ieee1275/openfw.c (grub_claimmap): Only call grub_map 
if the
	GRUB_IEEE1275_MAP_CLAIM bit is set in grub_ieee1275_flags.


--Apple-Mail-10--396187274
Content-Transfer-Encoding: quoted-printable
Content-Type: application/octet-stream; x-unix-mode=0644; name="map-claim.diff"
Content-Disposition: attachment;
	filename=map-claim.diff

?=20.vimrc=0A?=20build=0A?=20cscope.in.out=0A?=20cscope.out=0A?=20=
cscope.po.out=0A?=20map-claim.diff=0AIndex:=20=
boot/powerpc/ieee1275/cmain.c=0A=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0ARCS=20file:=20=
/cvsroot/grub/grub2/boot/powerpc/ieee1275/cmain.c,v=0Aretrieving=20=
revision=201.5=0Adiff=20-u=20-p=20-r1.5=20cmain.c=0A---=20=
boot/powerpc/ieee1275/cmain.c=0927=20Dec=202004=2013:46:20=20-0000=091.5=0A=
+++=20boot/powerpc/ieee1275/cmain.c=091=20Jan=202005=2019:53:29=20-0000=0A=
@@=20-56,7=20+56,8=20@@=20cmain=20(uint32_t=20r3,=20uint32_t=20r4=20=
__attrib=0A=20=0A=20=20=20=20=20=20=20grub_ieee1275_entry_fn=20=3D=20=
(intptr_t=20(*)(void=20*))=20r3;=0A=20=0A-=20=20=20=20=20=20=
grub_ieee1275_flags=20=3D=20GRUB_IEEE1275_NO_PARTITION_0;=0A+=20=20=20=20=
=20=20grub_ieee1275_flags=20=3D=20GRUB_IEEE1275_NO_PARTITION_0=0A+=09=09=09=
=20=20=20=20|=20GRUB_IEEE1275_MAP_CLAIM;=0A=20=0A=20=20=20=20=20=20=20/*=20=
Old=20World=20Open=20Firmware=20may=20use=204M-5M=20without=20claiming=20=
it.=20=20*/=0A=20=20=20=20=20=20=20grub_ieee1275_claim=20(0x00400000,=20=
0x00100000,=200,=200);=0AIndex:=20=
include/grub/powerpc/ieee1275/ieee1275.h=0A=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0ARCS=20file:=20=
/cvsroot/grub/grub2/include/grub/powerpc/ieee1275/ieee1275.h,v=0A=
retrieving=20revision=201.10=0Adiff=20-u=20-p=20-r1.10=20ieee1275.h=0A=
---=20include/grub/powerpc/ieee1275/ieee1275.h=0927=20Dec=202004=20=
13:46:20=20-0000=091.10=0A+++=20include/grub/powerpc/ieee1275/ieee1275.h=09=
1=20Jan=202005=2019:53:30=20-0000=0A@@=20-69,6=20+69,8=20@@=20extern=20=
grub_uint32_t=20grub_ieee1275_flags=0A=20=0A=20/*=20Old=20World=20=
firmware=20fails=20seek=20when=20"dev:0"=20is=20opened.=20=20*/=0A=20=
#define=20GRUB_IEEE1275_NO_PARTITION_0=200x1=0A+/*=20Is=20"map"=20=
required=20after=20"claim"?=20=20*/=0A+#define=20GRUB_IEEE1275_MAP_CLAIM=20=
0x2=0A=20=0A=20=0C=0A=20=0AIndex:=20kern/powerpc/ieee1275/openfw.c=0A=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0ARCS=20file:=20=
/cvsroot/grub/grub2/kern/powerpc/ieee1275/openfw.c,v=0Aretrieving=20=
revision=201.6=0Adiff=20-u=20-p=20-r1.6=20openfw.c=0A---=20=
kern/powerpc/ieee1275/openfw.c=0927=20Dec=202004=2013:46:20=20-0000=09=
1.6=0A+++=20kern/powerpc/ieee1275/openfw.c=091=20Jan=202005=2019:53:32=20=
-0000=0A@@=20-189,7=20+189,9=20@@=20grub_claimmap=20(grub_addr_t=20addr,=20=
grub_si=0A=20{=0A=20=20=20if=20(grub_ieee1275_claim=20(addr,=20size,=20=
0,=200))=0A=20=20=20=20=20return=20-1;=0A-=20=20if=20(grub_map=20(addr,=20=
addr,=20size,=200x00))=0A+=0A+=20=20if=20((grub_ieee1275_flags=20&=20=
GRUB_IEEE1275_MAP_CLAIM)=0A+=20=20=20=20=20=20&&=20grub_map=20(addr,=20=
addr,=20size,=200x00))=0A=20=20=20=20=20{=0A=20=20=20=20=20=20=20=
grub_ieee1275_release=20(addr,=20size);=0A=20=20=20=20=20=20=20return=20=
-1;=0A=

--Apple-Mail-10--396187274--



