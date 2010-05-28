Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OHo6Y-0003yT-Os
	for mharc-grub-devel@gnu.org; Thu, 27 May 2010 21:11:18 -0400
Received: from [140.186.70.92] (port=34478 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OHo6W-0003wd-Iy
	for grub-devel@gnu.org; Thu, 27 May 2010 21:11:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OHo6V-0004uj-Bw
	for grub-devel@gnu.org; Thu, 27 May 2010 21:11:16 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:23393)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OHo6V-0004uL-73
	for grub-devel@gnu.org; Thu, 27 May 2010 21:11:15 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4S1BBhI015044
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 28 May 2010 01:11:12 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4S12wFG004703
	for <grub-devel@gnu.org>; Fri, 28 May 2010 01:11:10 GMT
Received: from abhmt005.oracle.com by acsmt353.oracle.com
	with ESMTP id 304466901275009065; Thu, 27 May 2010 18:11:05 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 27 May 2010 18:11:05 -0700
Date: Thu, 27 May 2010 18:10:16 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4BFF1337.3020100@gmail.com>
Message-ID: <alpine.GSO.2.00.1005271809510.746358@oretfbsg.ybpny>
References: <4BFF1337.3020100@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-2084051612-1275009017=:746358"
X-Auth-Type: Internal IP
X-Source-IP: rcsinet15.oracle.com [148.87.113.117]
X-CT-RefId: str=0001.0A090202.4BFF1830.0135:SCFMA4539811,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [Patch] Discard incorrect nested partitions (fixes #29956)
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
X-List-Received-Date: Fri, 28 May 2010 01:11:18 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-2084051612-1275009017=:746358
Content-Type: TEXT/PLAIN; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE


  This patch will also fix (i.e. Solaris), which embeds a copy of the MBR's=
=20
partition table in the PBR.

  --S

Quoting Gr=E9goire Sutre, who wrote the following on Fri, 28 May 2010:

> Hi,
>
> Regarding the nested partition code, there is an implicit assumption
> that each partition should be contained in its parent, i.e. its sectors
> should also be sectors of its parent.
>
> This ``physical nesting'' is checked in grub_disk_read, but it would
> be better to check it before that.
>
> The attached patch discards partitions that are invalid w.r.t. physical
> nesting.  This solves, in particular, a problem related to NetBSD (and
> OpenBSD) disklabels.
>
> With this patch, ``external'' partitions in a disklabel simply do not
> show up as BSD partitions.  For instance (see bug #29956 for an image):
>
> MBR Partition table:
> 0: NetBSD    start 32, size 1000
> 1: DOS       start 1040, size 1000
>
> NetBSD Disklabel (stored in MBR partition 0)
> 5 partitions:
> #        size    offset     fstype [fsize bsize cpg/sgs]
> a:      1000        32     4.2BSD
> c:      1000        32     unused
> d:      2048         0     unused
> e:      1000      1040      MSDOS
>
>
> The e: partition is external: it is not contained in MBR NetBSD
> partition.
>
> Without the patch, we get:
>
> $ grub-probe -m /dev/null -t drive -d /dev/rvnd0e
> (/dev/rvnd0d,1,5)   # this is (/dev/rvnd0d,msdos1,bsd5)
> $ grub-probe -m /dev/null -t fs -d /dev/rvnd0e
> grub-probe: error: unknown filesystem.
>
> With the patch, we get:
>
> niagara# grub-probe -m /dev/null -t drive -d /dev/rvnd0e
> (/dev/rvnd0d,2)   # this is (/dev/rvnd0d,msdos2)
> niagara# grub-probe -m /dev/null -t fs -d /dev/rvnd0e
> fat
>
>
> The patch still accepts sub-partitions that start at the same
> (absolute) offset as the parent.  For instance, in the above example,
> ls -l in grub gives both (hd1,msdos1) and (hd1,msdos1,bsd1).  Should
> we discard (hd0,msdos1,bsd1), i.e. require that sub-partitions start
> at a strictly positive relative offset?
>
> Gr=E9goire
>
>
---559023410-2084051612-1275009017=:746358--

