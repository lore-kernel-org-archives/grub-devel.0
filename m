Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Uz6iT-0006S4-Kc
	for mharc-grub-devel@gnu.org; Tue, 16 Jul 2013 10:59:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37686)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eyusupov@gmail.com>) id 1Uz4oI-0003P5-Km
	for grub-devel@gnu.org; Tue, 16 Jul 2013 08:57:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eyusupov@gmail.com>) id 1Uz4oB-0006NC-NH
	for grub-devel@gnu.org; Tue, 16 Jul 2013 08:56:54 -0400
Received: from mail-wg0-x235.google.com ([2a00:1450:400c:c00::235]:59765)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eyusupov@gmail.com>) id 1Uz4oB-0006Md-Et
	for grub-devel@gnu.org; Tue, 16 Jul 2013 08:56:47 -0400
Received: by mail-wg0-f53.google.com with SMTP id y10so589198wgg.32
	for <grub-devel@gnu.org>; Tue, 16 Jul 2013 05:56:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=pdVkDwwN7DapzlZqwXLcHtmlPn4192YK2ggnhWJUlEg=;
	b=hoVw31r9ikFhFjJByMpqhqJIH0HcnvKnaJynCar57/wgldLaHlHx8a/oqeSd5rB9ZR
	vWl8RWOpnz+e6BrMW2w9cPjkqnn/T0NxFmPyM6u100ph/MtOry4liIShPLgGVStnubu1
	vXOzZGSntuCSTOWymXFtcm9mA/7h5b3Oa3mawk7ug4JUXXZWujbCY0dgRf3ZhGBUyXke
	u4U/dkcGUwD8D6tAY+14FBg5K+NK96meD2SJ6QUPKkLF6Z+e+nMjUm+4nSFy6E3U7xEn
	cOUmKKVaGGJmWFYVz58KZNnltYilaKyt9ZID88/+WIZhKd6AclAk9VH43+cXHo6INTvA
	G0Rw==
MIME-Version: 1.0
X-Received: by 10.194.104.74 with SMTP id gc10mr1121819wjb.48.1373979405915;
	Tue, 16 Jul 2013 05:56:45 -0700 (PDT)
Received: by 10.194.2.51 with HTTP; Tue, 16 Jul 2013 05:56:45 -0700 (PDT)
Date: Tue, 16 Jul 2013 16:56:45 +0400
Message-ID: <CAPpt4X28Aon5MB01i_AhA+A8zu_R6GB2L7-0hMsTVDDXbg273Q@mail.gmail.com>
Subject: Issue in grub-probe when boot device is located on device mapper
	partition.
From: Eldar Yusupov <eyusupov@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=047d7bf10b466b1c5204e1a082b7
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::235
X-Mailman-Approved-At: Tue, 16 Jul 2013 10:59:00 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Jul 2013 12:57:05 -0000

--047d7bf10b466b1c5204e1a082b7
Content-Type: text/plain; charset=ISO-8859-1

Hi,

I've hit an issue when trying to reinstall grub on my system.
My /boot partition is located on /dev/mapper/pdc_djabadcbjep1 device.
However, when grub-install executes grub-probe -t fs /boot, and the latter
one starts probing the filesystem, it incorrectly tries to open
hostdisk//dev/mapper/pdc_djabadcbje device instead
of hostdisk//dev/mapper/pdc_djabadcbje,msdos1.

Here's verbose output of grub-probe:
# grub2-probe -v -t fs /boot/
grub2-probe: info: cannot open `/boot/grub2/device.map': No such file or
directory.
grub2-probe: info: Looking for /dev/mapper/pdc_djabadcbjep1.
grub2-probe: info: /dev/mapper/pdc_djabadcbje is a parent of
/dev/mapper/pdc_djabadcbjep1.
grub2-probe: info: Looking for /dev/mapper/pdc_djabadcbjep1.
grub2-probe: info: /dev/mapper/pdc_djabadcbje is a parent of
/dev/mapper/pdc_djabadcbjep1.
grub2-probe: info: Looking for /dev/mapper/pdc_djabadcbjep1.
grub2-probe: info: /dev/mapper/pdc_djabadcbje is a parent of
/dev/mapper/pdc_djabadcbjep1.
grub2-probe: info: opening hostdisk//dev/mapper/pdc_djabadcbje.
grub2-probe: info: the size of hostdisk//dev/mapper/pdc_djabadcbje is
1953124992.
grub2-probe: error: unknown filesystem.

I think that the issue is in util/get_root.c
in convert_system_partition_to_system_disk() function - it does not seem to
determine if the device is partition or not for device-mapper case.

The following change seems to fix the issue, however I'm not really
familiar with device mapper and can't be sure if it's correct:

	  /* Counter-intuitively, device-mapper refers to the disk-like
	     device containing a DM-RAID partition device as a "child" of
	     the partition device.  */
	  child = dm_tree_next_child (&handle, node, 0);
	  if (! child)
	    {
	      grub_util_info ("%s has no DM children", path);
	      goto devmapper_out;
	    }
	  child_uuid = dm_tree_node_get_uuid (child);
	  if (! child_uuid)
	    {
	      grub_util_info ("%s child has no DM uuid", path);
	      goto devmapper_out;
	    }
	  else if (strncmp (child_uuid, "DMRAID-", 7) != 0)
	    {
	      grub_util_info ("%s child is not DM-RAID", path);
	      goto devmapper_out;
	    }
	  child_name = dm_tree_node_get_name (child);
	  if (! child_name)
	    {
	      grub_util_info ("%s child has no DM name", path);
	      goto devmapper_out;
	    }

  mapper_name = child_name;
+   *is_part = 1;

-- 
-- 
Regards,
Eldar Yusupov.

--047d7bf10b466b1c5204e1a082b7
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote">Hi,<br><div dir=3D"ltr"><div><b=
r></div><div>I&#39;ve hit an issue when trying to reinstall grub on my syst=
em.</div><div>My /boot partition is located on /dev/mapper/pdc_djabadcbjep1=
 device.</div>
<div>However, when grub-install executes grub-probe -t fs /boot, and the la=
tter one starts probing the filesystem, it incorrectly tries to open hostdi=
sk//dev/mapper/pdc_djabadcbje device instead of=A0hostdisk//dev/mapper/pdc_=
djabadcbje,msdos1.</div>

<div><br></div><div>Here&#39;s verbose output of grub-probe:</div><div><div=
># grub2-probe -v -t fs /boot/</div><div>grub2-probe: info: cannot open `/b=
oot/grub2/device.map&#39;: No such file or directory.</div><div>grub2-probe=
: info: Looking for /dev/mapper/pdc_djabadcbjep1.</div>

<div>grub2-probe: info: /dev/mapper/pdc_djabadcbje is a parent of /dev/mapp=
er/pdc_djabadcbjep1.</div><div>grub2-probe: info: Looking for /dev/mapper/p=
dc_djabadcbjep1.</div><div>grub2-probe: info: /dev/mapper/pdc_djabadcbje is=
 a parent of /dev/mapper/pdc_djabadcbjep1.</div>

<div>grub2-probe: info: Looking for /dev/mapper/pdc_djabadcbjep1.</div><div=
>grub2-probe: info: /dev/mapper/pdc_djabadcbje is a parent of /dev/mapper/p=
dc_djabadcbjep1.</div><div>grub2-probe: info: opening hostdisk//dev/mapper/=
pdc_djabadcbje.</div>

<div>grub2-probe: info: the size of hostdisk//dev/mapper/pdc_djabadcbje is =
1953124992.</div><div>grub2-probe: error: unknown filesystem.</div></div><d=
iv><br></div><div>I think that the issue is in util/get_root.c in=A0convert=
_system_partition_to_system_disk() function - it does not seem to determine=
 if the device is partition or not for device-mapper case.</div>

<div><br></div><div>The following change seems to fix the issue, however I&=
#39;m not really familiar with device mapper and can&#39;t be sure if it&#3=
9;s correct:</div><div><br></div><div><div><div><pre style=3D"white-space:p=
re-wrap;word-wrap:break-word">
	  /* Counter-intuitively, device-mapper refers to the disk-like
	     device containing a DM-RAID partition device as a &quot;child&quot; o=
f
	     the partition device.  */
	  child =3D dm_tree_next_child (&amp;handle, node, 0);
	  if (! child)
	    {
	      grub_util_info (&quot;%s has no DM children&quot;, path);
	      goto devmapper_out;
	    }
	  child_uuid =3D dm_tree_node_get_uuid (child);
	  if (! child_uuid)
	    {
	      grub_util_info (&quot;%s child has no DM uuid&quot;, path);
	      goto devmapper_out;
	    }
	  else if (strncmp (child_uuid, &quot;DMRAID-&quot;, 7) !=3D 0)
	    {
	      grub_util_info (&quot;%s child is not DM-RAID&quot;, path);
	      goto devmapper_out;
	    }
	  child_name =3D dm_tree_node_get_name (child);
	  if (! child_name)
	    {
	      grub_util_info (&quot;%s child has no DM name&quot;, path);
	      goto devmapper_out;
	    }=A0</pre></div><div><div style=3D"font-family:arial,sans-serif;font-s=
ize:13px"><span style=3D"white-space:pre-wrap">	 =A0</span><span style=3D"w=
hite-space:pre-wrap">	  </span>mapper_name =3D child_name;</div><div style=
=3D"font-family:arial,sans-serif;font-size:13px">
<span style=3D"white-space:pre-wrap">+	 =A0</span><span style=3D"white-spac=
e:pre-wrap">	  </span>*is_part =3D 1;</div><div style=3D"font-family:arial,=
sans-serif;font-size:13px"><br></div><div class=3D"" style=3D"font-family:a=
rial,sans-serif;font-size:13px">
</div></div></div></div></div></div>-- <br>-- <br>Regards, <br>Eldar Yusupo=
v.<br>
</div>

--047d7bf10b466b1c5204e1a082b7--

