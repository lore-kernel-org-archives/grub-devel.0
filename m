Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OErAP-0000IO-ML
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 17:51:05 -0400
Received: from [140.186.70.92] (port=54021 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OErAM-0000D7-Gk
	for grub-devel@gnu.org; Wed, 19 May 2010 17:51:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OEqy9-0000sm-N3
	for grub-devel@gnu.org; Wed, 19 May 2010 17:38:27 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:36923)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OEqy9-0000sW-Ff
	for grub-devel@gnu.org; Wed, 19 May 2010 17:38:25 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4JLcL1A003730
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 19 May 2010 21:38:22 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4JLcIC6027452
	for <grub-devel@gnu.org>; Wed, 19 May 2010 21:38:18 GMT
Received: from abhmt005.oracle.com by acsmt353.oracle.com
	with ESMTP id 252040471274304995; Wed, 19 May 2010 14:36:35 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 19 May 2010 14:36:34 -0700
Date: Wed, 19 May 2010 14:35:56 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4BF453B0.4000003@gmail.com>
Message-ID: <alpine.GSO.2.00.1005191434100.102552@oretfbsg.ybpny>
References: <4BF43084.9060702@isaac.cedarswampstudios.org>
	<106227877626403@192.168.2.69> <4BF453B0.4000003@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-1782774990-1274304957=:102552"
X-Auth-Type: Internal IP
X-Source-IP: rcsinet15.oracle.com [148.87.113.117]
X-CT-RefId: str=0001.0A090208.4BF45A4F.0008:SCFMA4539811,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Migrations to xorriso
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
X-List-Received-Date: Wed, 19 May 2010 21:51:04 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-1782774990-1274304957=:102552
Content-Type: TEXT/PLAIN; charset=UTF-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE


Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the following=
 on...:

> Thomas Schmitt wrote:
>> Hi,
>>
>> Isaac Dupree wrote:
>>
>>> What size range are the whole images?
>>>
>>
>> The minimum output of grub-mkrescue 1.98 with
>> xorriso is 1544192 bytes.
>> grub-mkisofs: 1550336
>> genisoimage:  1859584 (-307200 with -no-pad)
>>
>> One may add lots of other files, of course.
>>
>>
>>
>>> Also I guess no one compresses whole ISOs
>>>
>>
>> It makes few sense to compress the ISO as a
>> whole. But one could compress some files in it.
>>
>> One could implement a reader for H. Peter Anvin's
>> zisofs format in GRUB's ISO 9660 reader - if not
>> present already.
>> zisofs is a transparent content compression of
>> single files. A reader is implemented in the
>> Linux kernel. See macro CONFIG_ZISOFS in
>> fs/isofs/*.[ch].
>> An authorised description is given in
>> doc/zisofs_format.txt of xorriso resp. in
>>   http://bazaar.launchpad.net/~libburnia-team/libisofs/scdbackup/annotat=
e/head:/doc/zisofs_format.txt
>> The ISO 9660 directory tree stays uncompressed.
>> Compressed and uncompressed files can be mixed.
>>
>> xorriso can produce zisofs compressed data files
>> on the fly (needs zlib).
>> A grub-mkrescue 1.98 image with all files
>> compressed has 884736 bytes. But one would have
>> to leave those files uncompressed which are
>> needed for reading ISO 9660 and zisofs
>> compression.
>>
>>
> I'm not sure that zisofs is useful for grub. We already have support for
> .gz files. xz support is coming. Compressing explicitly we would avoid
> to accidently compressing files we need uncompressed. Also we're more
> fs-independent.
> Implementing zisofs reader may have some value but isn't a priority.

  For the record, Solaris uses a ISO9660 filesystem image with individual=
=20
compressed files, but this is mainly useful for being able to have a boot=
=20
archive that grub2 does not have to completely decompress before loading=20
into memory (so we get the benefit of a nearly-compressed filesystem image)=
=20
without the overhead (taking the overhead on read operations).  The value t=
o=20
grub2, though, is unknown.

  --S
---559023410-1782774990-1274304957=:102552--

