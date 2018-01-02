Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eWJig-0000ie-L3
	for mharc-grub-devel@gnu.org; Tue, 02 Jan 2018 05:22:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46001)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1eWJie-0000iJ-9h
	for grub-devel@gnu.org; Tue, 02 Jan 2018 05:22:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1eWJic-0000xD-M1
	for grub-devel@gnu.org; Tue, 02 Jan 2018 05:22:52 -0500
Received: from mail-it0-x235.google.com ([2607:f8b0:4001:c0b::235]:38031)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <michel.hermier@gmail.com>)
	id 1eWJic-0000x2-FA
	for grub-devel@gnu.org; Tue, 02 Jan 2018 05:22:50 -0500
Received: by mail-it0-x235.google.com with SMTP id r6so38940488itr.3
	for <grub-devel@gnu.org>; Tue, 02 Jan 2018 02:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=oEVmE0M+hAdJ0wTQ75kd62GFmc4HdjEd2j9qHksbjoM=;
	b=ucUR4QgQ7uWX7CJ9B4Xg5ibmI0hbfW3yd0iXehahpsUgP1PRVKyKCfDPjcV4zhGZWT
	cOngsG2BGbd51Om4kuAW9QF/BNRvN4D7CU+fyI6cxQAMcAgmQ5VRi20jE2O+SsgFv9ZM
	lPzjxV66947/PgqKZLOqjv6EMvuMJyEz5CCvBCgorVyH0VYs6S5jDZ4awqpgbh2UR+jg
	NZojLJ/fheAfaGq7Lbe5Mk0DYkUPJ25x5aQjAcY5dJhwHRsRQFHCpu4ZkbadA/7BTt0U
	OXqjtDJ3Lehcit41Q9VesvCr2Z631xfF1ix1GGnhTlJ1dgJ6fOEhoHbY9BRGFfApaieE
	qq4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=oEVmE0M+hAdJ0wTQ75kd62GFmc4HdjEd2j9qHksbjoM=;
	b=D3OUI623vUVlBSMfTqr4GovJwF97e1YSMaYe4pTXw+cZgtcrhKlZtufJ4jzH1ZavtR
	1E++aN9a7nVSwQrXftbxS8QoftwzlZV18u9HL9LFwBPvRqe4I5MbnJfRLdNuCNN0OtCC
	5lV7eoJZGsCE7WOo2LGCPgb+Paw+gVBlv6gKSpFWvdIQMn2tOBTvMQbgdmL611ybwbBC
	2aTHWNtmdtFCjCJ4Oj0yVKlV4IpQkuaLKxGU6Om3FG1rl5XCg2haJyYBS0z+7kvQPvmi
	X0O5T5/d/NY2RQhCR4Y31el5oNjfMVpVVGXs8+dbBZ12VpvT8Szz8t3m/qIT/S5xvh87
	0vlA==
X-Gm-Message-State: AKGB3mLzMOBh5OPtxtf64CGUakXvM5a/KgPsuLLNzYvgSTMcWYzqxUTf
	OQ0dTgGb3FWx1PL3ZtU0qbT3O5meLyYgPkw0sic=
X-Google-Smtp-Source: ACJfBov3OTOgMSbGC5sEXXbc5qAdNee4n+Yje+Msm4ECIOKbebTl6CqKJt8DtSRVjBdkZSEmMpvyw3lnus8iAPAD4Rk=
X-Received: by 10.36.48.82 with SMTP id q79mr63673588itq.75.1514888569181;
	Tue, 02 Jan 2018 02:22:49 -0800 (PST)
MIME-Version: 1.0
Received: by 10.2.35.14 with HTTP; Tue, 2 Jan 2018 02:22:48 -0800 (PST)
Received: by 10.2.35.14 with HTTP; Tue, 2 Jan 2018 02:22:48 -0800 (PST)
In-Reply-To: <CAAZ5spAsgcX_PLKOPsx8gVBsVo6dc4V-Wn7Gt9uxb8=LyMTAiA@mail.gmail.com>
References: <alpine.DEB.2.11.1801021056460.16418@manul.sfritsch.de>
	<CAAZ5spAsgcX_PLKOPsx8gVBsVo6dc4V-Wn7Gt9uxb8=LyMTAiA@mail.gmail.com>
From: Michel Hermier <michel.hermier@gmail.com>
Date: Tue, 2 Jan 2018 11:22:48 +0100
Message-ID: <CAAZ5spAm2KEEjZJRDrPGH+GGdcw14HE8H4WreU3zKvXxOeyDqQ@mail.gmail.com>
Subject: Re: [PATCH] Better ahci error handling
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a1140ad5e0a5bbf0561c87bb3"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Jan 2018 10:22:54 -0000

--001a1140ad5e0a5bbf0561c87bb3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,
IS_FATAL_ERROR sounds like a utility macro, I would add a parameter to test
the flags and make it return a Bool compatible value.
My 2 cents comments.
Cheers

Le 2 janv. 2018 11:05, "Stefan Fritsch" <sf@sfritsch.de> a =C3=A9crit :

Hi,

on a Fujitsu E744 laptop we have a problem that sometimes there is a
very long delay (up to several minutes) when booting from hard disk.
It seems accessing the DVD drive (which has no disk inserted)
sometimes fails with some errors that are not correctly handled by
grub, which leads to each access being stalled until the 20s timeout
triggers. This seems to happen when grub is trying to read
filesystem/partition data.

Example debug output:

disk/ahci.c:1020: AHCI command scheduled
disk/ahci.c:1022: AHCI tfd =3D 50
disk/ahci.c:1024: AHCI inten =3D 7dc000ff
disk/ahci.c:1026: AHCI intstatus =3D 3
disk/ahci.c:1031: AHCI inten =3D 7dc000ff
disk/ahci.c:1033: AHCI tfd =3D 50
disk/ahci.c:1036: AHCI sig =3D eb140101
disk/ahci.c:1038: AHCI tfd =3D 2051
disk/ahci.c:1049: AHCI status <1 1 40000001 2051>
disk/ahci.c:926: AHCI tfd =3D 2051
disk/ahci.c:932: AHCI tfd =3D 2051
disk/ahci.c:936: AHCI tfd =3D 2051
disk/ahci.c:942: grub_ahci_read (size=3D0, cmdsize =3D 0)
disk/ahci.c:957: AHCI tfd =3D 2051, CL=3D0xda455000
disk/ahci.c:968: AHCI tfd =3D 2051
disk/ahci.c:980: AHCI tfd =3D 2051
disk/ahci.c:987: AHCI tfd =3D 2051
disk/ahci.c:998: cfis: 27 80 08 00 00 00 00 00
disk/ahci.c:1003: cfis: 00 00 00 00 00 00 00 00
disk/ahci.c:1015: PRDT =3D da453000, 0, ffffffff (128)

The problem is that the command_issue bit that is checked in the loop
is only reset if the "HBA receives a FIS which clears the BSY, DRQ, and
ERR bits for the command", but the ERR bit is never cleared.

The patch below seems to fix the issue by checking the error bits in
the interrupt status register. According to the AHCI 1.2 spec,
"Interrupt sources that are disabled (=E2=80=980=E2=80=99) are still reflec=
ted in the
status registers.", so this should work even though grub uses polling.
The relevant bit in our case is the Task File Error Status (TFES),
which is equivalent to the ERR bit 0 in tfd. But the patch below also
checks the other error bits except for the "Interface non-fatal error
status" bit.

Cheers,
Stefan

diff --git a/grub-core/disk/ahci.c b/grub-core/disk/ahci.c
--- a/grub-core/disk/ahci.c
+++ b/grub-core/disk/ahci.c
@@ -82,6 +82,19 @@ enum grub_ahci_hba_port_command
     GRUB_AHCI_HBA_PORT_CMD_FR =3D 0x4000,
   };

+enum grub_ahci_hba_port_int_status
+  {
+         GRUB_AHCI_HBA_PORT_IS_IFS  =3D (1UL << 27),
+         GRUB_AHCI_HBA_PORT_IS_HBDS =3D (1UL << 28),
+         GRUB_AHCI_HBA_PORT_IS_HBFS =3D (1UL << 29),
+         GRUB_AHCI_HBA_PORT_IS_TFES =3D (1UL << 30),
+  };
+#define IS_FATAL_ERROR (\
+       GRUB_AHCI_HBA_PORT_IS_IFS| \
+       GRUB_AHCI_HBA_PORT_IS_HBDS|\
+       GRUB_AHCI_HBA_PORT_IS_HBFS|\
+       GRUB_AHCI_HBA_PORT_IS_TFES)
+
 struct grub_ahci_hba
 {
   grub_uint32_t cap;
@@ -1026,7 +1039,8 @@ grub_ahci_readwrite_real (struct grub_ahci_device
*dev,

   endtime =3D grub_get_time_ms () + (spinup ? 20000 : 20000);
   while ((dev->hba->ports[dev->port].command_issue & 1))
-    if (grub_get_time_ms () > endtime)
+    if (grub_get_time_ms () > endtime ||
+       (dev->hba->ports[dev->port].intstatus & IS_FATAL_ERROR))
       {
        grub_dprintf ("ahci", "AHCI status <%x %x %x %x>\n",
                      dev->hba->ports[dev->port].command_issue,
@@ -1034,7 +1048,10 @@ grub_ahci_readwrite_real (struct grub_ahci_device
*dev,
                      dev->hba->ports[dev->port].intstatus,
                      dev->hba->ports[dev->port].task_file_data);
        dev->hba->ports[dev->port].command_issue =3D 0;
-       err =3D grub_error (GRUB_ERR_IO, "AHCI transfer timed out");
+       if (dev->hba->ports[dev->port].intstatus & IS_FATAL_ERROR)
+         err =3D grub_error (GRUB_ERR_IO, "AHCI transfer error");
+       else
+         err =3D grub_error (GRUB_ERR_IO, "AHCI transfer timed out");
        if (!reset)
          grub_ahci_reset_port (dev, 1);
        break;
_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--001a1140ad5e0a5bbf0561c87bb3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi,<div dir=3D"auto">IS_FATAL_ERROR sounds like a utility=
 macro, I would add a parameter to test the flags and make it return a Bool=
 compatible value.</div><div dir=3D"auto">My 2 cents comments.</div><div di=
r=3D"auto">Cheers</div></div><div class=3D"gmail_extra"><br><div class=3D"g=
mail_quote">Le=C2=A02 janv. 2018 11:05, &quot;Stefan Fritsch&quot; &lt;<a h=
ref=3D"mailto:sf@sfritsch.de">sf@sfritsch.de</a>&gt; a =C3=A9crit=C2=A0:<br=
 type=3D"attribution"><blockquote class=3D"quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
on a Fujitsu E744 laptop we have a problem that sometimes there is a<br>
very long delay (up to several minutes) when booting from hard disk.<br>
It seems accessing the DVD drive (which has no disk inserted)<br>
sometimes fails with some errors that are not correctly handled by<br>
grub, which leads to each access being stalled until the 20s timeout<br>
triggers. This seems to happen when grub is trying to read<br>
filesystem/partition data.<br>
<br>
Example debug output:<br>
<br>
disk/ahci.c:1020: AHCI command scheduled<br>
disk/ahci.c:1022: AHCI tfd =3D 50<br>
disk/ahci.c:1024: AHCI inten =3D 7dc000ff<br>
disk/ahci.c:1026: AHCI intstatus =3D 3<br>
disk/ahci.c:1031: AHCI inten =3D 7dc000ff<br>
disk/ahci.c:1033: AHCI tfd =3D 50<br>
disk/ahci.c:1036: AHCI sig =3D eb140101<br>
disk/ahci.c:1038: AHCI tfd =3D 2051<br>
disk/ahci.c:1049: AHCI status &lt;1 1 40000001 2051&gt;<br>
disk/ahci.c:926: AHCI tfd =3D 2051<br>
disk/ahci.c:932: AHCI tfd =3D 2051<br>
disk/ahci.c:936: AHCI tfd =3D 2051<br>
disk/ahci.c:942: grub_ahci_read (size=3D0, cmdsize =3D 0)<br>
disk/ahci.c:957: AHCI tfd =3D 2051, CL=3D0xda455000<br>
disk/ahci.c:968: AHCI tfd =3D 2051<br>
disk/ahci.c:980: AHCI tfd =3D 2051<br>
disk/ahci.c:987: AHCI tfd =3D 2051<br>
disk/ahci.c:998: cfis: 27 80 08 00 00 00 00 00<br>
disk/ahci.c:1003: cfis: 00 00 00 00 00 00 00 00<br>
disk/ahci.c:1015: PRDT =3D da453000, 0, ffffffff (128)<br>
<br>
The problem is that the command_issue bit that is checked in the loop<br>
is only reset if the &quot;HBA receives a FIS which clears the BSY, DRQ, an=
d<br>
ERR bits for the command&quot;, but the ERR bit is never cleared.<br>
<br>
The patch below seems to fix the issue by checking the error bits in<br>
the interrupt status register. According to the AHCI 1.2 spec,<br>
&quot;Interrupt sources that are disabled (=E2=80=980=E2=80=99) are still r=
eflected in the<br>
status registers.&quot;, so this should work even though grub uses polling.=
<br>
The relevant bit in our case is the Task File Error Status (TFES),<br>
which is equivalent to the ERR bit 0 in tfd. But the patch below also<br>
checks the other error bits except for the &quot;Interface non-fatal error<=
br>
status&quot; bit.<br>
<br>
Cheers,<br>
Stefan<br>
<br>
diff --git a/grub-core/disk/ahci.c b/grub-core/disk/ahci.c<br>
--- a/grub-core/disk/ahci.c<br>
+++ b/grub-core/disk/ahci.c<br>
@@ -82,6 +82,19 @@ enum grub_ahci_hba_port_command<br>
=C2=A0 =C2=A0 =C2=A0GRUB_AHCI_HBA_PORT_CMD_FR =3D 0x4000,<br>
=C2=A0 =C2=A0};<br>
<br>
+enum grub_ahci_hba_port_int_status<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_AHCI_HBA_PORT_IS_IFS=C2=A0 =3D (1UL=
 &lt;&lt; 27),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_AHCI_HBA_PORT_IS_HBDS =3D (1UL &lt;=
&lt; 28),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_AHCI_HBA_PORT_IS_HBFS =3D (1UL &lt;=
&lt; 29),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_AHCI_HBA_PORT_IS_TFES =3D (1UL &lt;=
&lt; 30),<br>
+=C2=A0 };<br>
+#define IS_FATAL_ERROR (\<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_AHCI_HBA_PORT_IS_IFS| \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_AHCI_HBA_PORT_IS_HBDS|\<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_AHCI_HBA_PORT_IS_HBFS|\<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_AHCI_HBA_PORT_IS_TFES)<br>
+<br>
=C2=A0struct grub_ahci_hba<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_uint32_t cap;<br>
@@ -1026,7 +1039,8 @@ grub_ahci_readwrite_real (struct grub_ahci_device *de=
v,<br>
<br>
=C2=A0 =C2=A0endtime =3D grub_get_time_ms () + (spinup ? 20000 : 20000);<br=
>
=C2=A0 =C2=A0while ((dev-&gt;hba-&gt;ports[dev-&gt;port].<wbr>command_issue=
 &amp; 1))<br>
-=C2=A0 =C2=A0 if (grub_get_time_ms () &gt; endtime)<br>
+=C2=A0 =C2=A0 if (grub_get_time_ms () &gt; endtime ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0(dev-&gt;hba-&gt;ports[dev-&gt;port].<wbr>intst=
atus &amp; IS_FATAL_ERROR))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;ahci&quot;, &quot;AHCI stat=
us &lt;%x %x %x %x&gt;\n&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 dev-&gt;hba-&gt;ports[dev-&gt;port].<wbr>command_issue,<br>
@@ -1034,7 +1048,10 @@ grub_ahci_readwrite_real (struct grub_ahci_device *d=
ev,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 dev-&gt;hba-&gt;ports[dev-&gt;port].<wbr>intstatus,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 dev-&gt;hba-&gt;ports[dev-&gt;port].<wbr>task_file_data);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;hba-&gt;ports[dev-&gt;port].<wbr>comman=
d_issue =3D 0;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_error (GRUB_ERR_IO, &quot;AHCI tra=
nsfer timed out&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (dev-&gt;hba-&gt;ports[dev-&gt;port].<wbr>in=
tstatus &amp; IS_FATAL_ERROR)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_error (GRUB_ERR_IO, &quot;A=
HCI transfer error&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_error (GRUB_ERR_IO, &quot;A=
HCI transfer timed out&quot;);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!reset)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ahci_reset_port (dev, 1);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>______________________________<wbr>__=
_______________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div>

--001a1140ad5e0a5bbf0561c87bb3--

