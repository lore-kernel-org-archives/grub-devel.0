Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ObPYP-00015r-Vg
	for mharc-grub-devel@gnu.org; Tue, 20 Jul 2010 23:01:06 -0400
Received: from [140.186.70.92] (port=38458 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ObPYM-000130-HX
	for Grub-devel@gnu.org; Tue, 20 Jul 2010 23:01:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <famcool@gmail.com>) id 1ObPQ0-0000uw-Pc
	for Grub-devel@gnu.org; Tue, 20 Jul 2010 22:52:25 -0400
Received: from mail-gx0-f169.google.com ([209.85.161.169]:53460)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <famcool@gmail.com>) id 1ObPQ0-0000uj-Lp
	for Grub-devel@gnu.org; Tue, 20 Jul 2010 22:52:24 -0400
Received: by gxk4 with SMTP id 4so4250947gxk.0
	for <Grub-devel@gnu.org>; Tue, 20 Jul 2010 19:52:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:cc:content-type;
	bh=c14jq+KTB9OpJFvWXknNdHm+cbhFI58Nos9cpqL1csw=;
	b=TamVUsGquhz5btY1ODChW9e646qdCI9rmLgYq+8om8CuSWSRQI7zvT8FSUUmnsEh/x
	q/QUrHM8mfpgF4fMELlGr6maHR1+7QTmnMJY4ruuX5tIaCE3qV2RiCLkJEY2q0dGS7n6
	94YHhw1ziApfzXmOwy2i8xgwG9Vr087FCEgo4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:cc:content-type;
	b=joJm3gEjBCBMBaRx93hTv0qEoGPFLtN/MPZo1e7vdiniBbqvVMLyzUESjI6zcMksuc
	5dskpJkH0mtJs8bRt0p+PJdA3M5gxsnPEqIhQpIrnB0fKNtR7VMNRulSabEs0PzwKvvO
	Z2n3H1ZO/KzqJjwydYjYX9ZD5ugjo+7o6CE1w=
Received: by 10.90.97.9 with SMTP id u9mr925252agb.175.1279680743237; Tue, 20 
	Jul 2010 19:52:23 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.91.55.25 with HTTP; Tue, 20 Jul 2010 19:52:03 -0700 (PDT)
From: Fam Zheng <famcool@gmail.com>
Date: Wed, 21 Jul 2010 10:52:03 +0800
Message-ID: <AANLkTinge1HOLXBNsHnCndfpLJo0GI7RgTUEUxTrxCpb@mail.gmail.com>
To: The development of GNU GRUB <Grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636164a55207281048bdce495
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Erik van der Kouwe <erikvdk@gmail.com>
Subject: [PATCH] MINIX subpartition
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
X-List-Received-Date: Wed, 21 Jul 2010 03:01:04 -0000

--001636164a55207281048bdce495
Content-Type: text/plain; charset=UTF-8

Hi,

This patch is for handling the field of start in subpartition's partition
table of MINIX.

Why and how:

With the latest trunk source, the subpartition is found by GRUB, partition
names like (hd0,msdos1,msdos1) can be recognized, but the problem is the
'start' of partition: in the partition table for MINIX subpartitions (the
table found at the end of the first sector of (hd0,msdos1) in this example),
the field "start" is treated as an relative value, where for MINIX it is
actually an absolute one.

To solve this inconsistency, I patched to convert the value stored on
harddisk to relative simply by a subtraction, this happens only when a MINIX
type (type field == 0x81) subpartition within a MINIX type primary partition
is encountered, with the msdos partition map.

To simplify the comparison of container's partition type, another field
"type" is added in struct grub_partition.


=== modified file 'include/grub/partition.h'
--- include/grub/partition.h 2010-07-14 09:26:17 +0000
+++ include/grub/partition.h 2010-07-21 02:42:37 +0000
@@ -60,6 +60,9 @@ struct grub_partition
   /* The index of this partition in the partition table.  */
   int index;

+  /* The type number of this partition in msdos partition table */
+  grub_uint32_t type;
+
   /* Parent partition (physically contains this partition).  */
   struct grub_partition *parent;


=== modified file 'partmap/msdos.c'
--- partmap/msdos.c 2010-03-26 14:44:13 +0000
+++ partmap/msdos.c 2010-07-21 02:40:43 +0000
@@ -82,8 +82,14 @@ pc_partition_map_iterate (grub_disk_t di
   e = mbr.entries + p.index;

   p.start = p.offset + grub_le_to_cpu32 (e->start);
+  if(disk->partition
+    && disk->partition->partmap
+    && !grub_strcmp(disk->partition->partmap->name,"msdos")
+    && disk->partition->type == GRUB_PC_PARTITION_TYPE_LINUX_MINIX
+    && e->type == GRUB_PC_PARTITION_TYPE_LINUX_MINIX)
+      p.start -= disk->partition->start;
   p.len = grub_le_to_cpu32 (e->length);
-
+  p.type = e->type;
   grub_dprintf ("partition",
  "partition %d: flag 0x%x, type 0x%x, start 0x%llx, len 0x%llx\n",
  p.index, e->flag, e->type,


-- 
Best Regards!
Fam Zheng

--001636164a55207281048bdce495
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,<div><br></div><div>This patch is for handling the field of start in sub=
partition&#39;s partition table of MINIX.<br clear=3D"all"><br></div><div>W=
hy and how:</div><div><br></div><div><span class=3D"Apple-style-span" style=
=3D"font-family: arial, sans-serif; font-size: 10.8333px; border-collapse: =
collapse; "><div>

With the latest trunk source, the subpartition is found by GRUB, partition =
names like (hd0,msdos1,msdos1) can be recognized, but the problem is the &#=
39;start&#39; of partition: in the partition table for MINIX subpartitions =
(the table found at the end of the first sector of (hd0,msdos1) in this exa=
mple), the field &quot;start&quot; is treated as an relative value, where f=
or MINIX it is actually an absolute one.=C2=A0</div>

<div><br></div><div>To solve this inconsistency, I patched to convert the v=
alue stored on harddisk to relative simply by a=C2=A0subtraction, this happ=
ens only when a MINIX type (type field =3D=3D 0x81) subpartition within a M=
INIX type primary partition is encountered, with the msdos partition map.</=
div>

<div><br></div><div>To simplify the comparison of container&#39;s partition=
 type, another field &quot;type&quot; is added in struct grub_partition.</d=
iv><div><br></div><div><br></div><div><div>=3D=3D=3D modified file &#39;inc=
lude/grub/partition.h&#39;</div>

<div>--- include/grub/partition.h<span class=3D"Apple-tab-span" style=3D"wh=
ite-space:pre">	</span>2010-07-14 09:26:17 +0000</div><div>+++ include/grub=
/partition.h<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</spa=
n>2010-07-21 02:42:37 +0000</div>

<div>@@ -60,6 +60,9 @@ struct grub_partition</div><div>=C2=A0=C2=A0 /* The =
index of this partition in the partition table. =C2=A0*/</div><div>=C2=A0=
=C2=A0 int index;</div><div>=C2=A0</div><div>+ =C2=A0/* The type number of =
this partition in msdos partition table */</div>

<div>+ =C2=A0grub_uint32_t type;</div><div>+ =C2=A0</div><div>=C2=A0=C2=A0 =
/* Parent partition (physically contains this partition). =C2=A0*/</div><di=
v>=C2=A0=C2=A0 struct grub_partition *parent;</div><div>=C2=A0</div><div><b=
r></div><div>=3D=3D=3D modified file &#39;partmap/msdos.c&#39;</div>

<div>--- partmap/msdos.c<span class=3D"Apple-tab-span" style=3D"white-space=
:pre">	</span>2010-03-26 14:44:13 +0000</div><div>+++ partmap/msdos.c<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>2010-07-21 02:40=
:43 +0000</div>

<div>@@ -82,8 +82,14 @@ pc_partition_map_iterate (grub_disk_t di</div><div>=
=C2=A0<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =C2=
=A0e =3D mbr.entries + p.index;</div><div>=C2=A0</div><div>=C2=A0<span clas=
s=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =C2=A0p.start =3D p=
.offset + grub_le_to_cpu32 (e-&gt;start);</div>

<div>+<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =C2=
=A0if(disk-&gt;partition=C2=A0</div><div>+<span class=3D"Apple-tab-span" st=
yle=3D"white-space:pre">	</span> =C2=A0 =C2=A0&amp;&amp; disk-&gt;partition=
-&gt;partmap</div><div>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =C2=A0 =
=C2=A0&amp;&amp; !grub_strcmp(disk-&gt;partition-&gt;partmap-&gt;name,&quot=
;msdos&quot;)</div>
<div>+<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =C2=
=A0 =C2=A0&amp;&amp; disk-&gt;partition-&gt;type =3D=3D GRUB_PC_PARTITION_T=
YPE_LINUX_MINIX</div><div>+<span class=3D"Apple-tab-span" style=3D"white-sp=
ace:pre">	</span> =C2=A0 =C2=A0&amp;&amp; e-&gt;type =3D=3D GRUB_PC_PARTITI=
ON_TYPE_LINUX_MINIX)</div>

<div>+<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =C2=
=A0 =C2=A0 =C2=A0p.start -=3D disk-&gt;partition-&gt;start;</div><div>=C2=
=A0<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =C2=A0=
p.len =3D grub_le_to_cpu32 (e-&gt;length);</div>

<div>-</div><div>+<span class=3D"Apple-tab-span" style=3D"white-space:pre">=
	</span> =C2=A0p.type =3D e-&gt;type;</div><div>=C2=A0<span class=3D"Apple-=
tab-span" style=3D"white-space:pre">	</span> =C2=A0grub_dprintf (&quot;part=
ition&quot;,</div><div>

=C2=A0<span class=3D"Apple-tab-span" style=3D"white-space:pre">			</span>&q=
uot;partition %d: flag 0x%x, type 0x%x, start 0x%llx, len 0x%llx\n&quot;,</=
div><div>=C2=A0<span class=3D"Apple-tab-span" style=3D"white-space:pre">			=
</span>p.index, e-&gt;flag, e-&gt;type,</div>

</div><div><br></div></span></div><div><br>-- <br>Best Regards!<br>Fam Zhen=
g<br>
</div>

--001636164a55207281048bdce495--

