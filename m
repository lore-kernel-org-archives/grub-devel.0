Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SILPO-0004JI-2Y
	for mharc-grub-devel@gnu.org; Thu, 12 Apr 2012 10:54:02 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tripun@gmail.com>) id 1SILPI-0004J1-Fx
	for grub-devel@gnu.org; Thu, 12 Apr 2012 10:54:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tripun@gmail.com>) id 1SILPB-0006rM-NO
	for grub-devel@gnu.org; Thu, 12 Apr 2012 10:53:56 -0400
Received: from mail-vx0-f169.google.com ([209.85.220.169]:43901)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tripun@gmail.com>) id 1SILPB-0006qx-GO
	for grub-devel@gnu.org; Thu, 12 Apr 2012 10:53:49 -0400
Received: by vcbfk14 with SMTP id fk14so1772527vcb.0
	for <grub-devel@gnu.org>; Thu, 12 Apr 2012 07:53:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=Q/0LSazIQ4WfbuTBFcBVZjpf6h7W0MbSxkjJ/1Qeke4=;
	b=hoEUfmNK+Jbzhm5skEDpAqk6YIoEBig2GJQAm5PN8X1SnTy3BW4n7tA4gYX+HtRKxL
	QiC6MTEDO9vBOm1eDloVJI/czcrxKm7OVSt7MC0rTq0MbVUt86nkVLHyr4K031QwnWfj
	dfLy/P5omOXOONHht4N5iyxdkto9+v76fVrzQnYWmhsTqPyXnLH9tbUxCL9xnRHC3GdT
	0XV7XOi4jV67CK1ZnKWEwEMqLhC6Z9HGP6RTMlc+ssYbryU73dQctHM/FMGX4JQAAOQO
	geYEZKkBzrtzpTm1+APKQ10HYHU2bifHiAbZ7C/hWg1v7bUfL/e2FJJDlFyo9Q8uwVHR
	ceIA==
Received: by 10.52.26.48 with SMTP id i16mr1157641vdg.32.1334242427574; Thu,
	12 Apr 2012 07:53:47 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.220.176.137 with HTTP; Thu, 12 Apr 2012 07:53:32 -0700 (PDT)
In-Reply-To: <4F86EAE8.9080006@gmail.com>
References: <CAF49s6Ge9LZ50rVxeoSDssXAPAS3SoekUkgLuKU30sL2LyCPsQ@mail.gmail.com>
	<4F86DFB9.4010702@gmail.com>
	<CAF49s6FddAUgNrGx0_r4n1D77Un9n6Rtkx7j-vE9bTS2OC7vDQ@mail.gmail.com>
	<4F86EAE8.9080006@gmail.com>
From: tripun goel <tripun@gmail.com>
Date: Thu, 12 Apr 2012 20:23:32 +0530
Message-ID: <CAF49s6FQ-HokXE01+f7yNR8riu097Dh-03Bd5-vGZxZpvKnwCQ@mail.gmail.com>
Subject: Re: disklabel support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.220.169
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
X-List-Received-Date: Thu, 12 Apr 2012 14:54:01 -0000

On Thu, Apr 12, 2012 at 8:17 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 12.04.2012 16:43, tripun goel wrote:
>> Please see if this helps ?
>> http://leaf.dragonflybsd.org/cgi/web-man?command=3Ddisklabel64&section=
=3D8
> It doesn't. You need on-disk format.
>
72/*
73 * A disklabel64 starts at slice relative offset 0, NOT SECTOR 1.  In
74 * otherwords, d_magic is at byte offset 512 within the slice, regardless
75 * of the sector size.
76 *
77 * The d_reserved0 area is not included in the crc and any kernel writeba=
ck
78 * of the label will not change the d_reserved area on-disk.  It is purel=
y
79 * a shim to allow us to avoid sector calculations when reading or
80 * writing the label.  Since byte offsets are used in our 64 bit disklabe=
l,
81 * the entire disklabel and the I/O required to access it becomes
82 * sector-agnostic.
83 */
84struct disklabel64 {
85	char	  d_reserved0[512];	/* reserved or unused */
86	u_int32_t d_magic;		/* the magic number */
87	u_int32_t d_crc;		/* crc32() d_magic thru last part */
88	u_int32_t d_align;		/* partition alignment requirement */
89	u_int32_t d_npartitions;	/* number of partitions */
90	struct uuid d_stor_uuid;	/* unique uuid for label */
91
92	u_int64_t d_total_size;		/* total size incl everything (bytes) */
93	u_int64_t d_bbase;		/* boot area base offset (bytes) */
94					/* boot area is pbase - bbase */
95	u_int64_t d_pbase;		/* first allocatable offset (bytes) */
96	u_int64_t d_pstop;		/* last allocatable offset+1 (bytes) */
97	u_int64_t d_abase;		/* location of backup copy if not 0 */
98
99	u_char	  d_packname[64];
100	u_char    d_reserved[64];
101
102	/*
103	 * Note: offsets are relative to the base of the slice, NOT to
104	 * d_pbase.  Unlike 32 bit disklabels the on-disk format for
105	 * a 64 bit disklabel remains slice-relative.
106	 *
107	 * An uninitialized partition has a p_boffset and p_bsize of 0.
108	 *
109	 * If p_fstype is not supported for a live partition it is set
110	 * to FS_OTHER.  This is typically the case when the filesystem
111	 * is identified by its uuid.
112	 */
113	struct partition64 {		/* the partition table */
114		u_int64_t p_boffset;	/* slice relative offset, in bytes */
115		u_int64_t p_bsize;	/* size of partition, in bytes */
116		u_int8_t  p_fstype;
117		u_int8_t  p_unused01;	/* reserved, must be 0 */
118		u_int8_t  p_unused02;	/* reserved, must be 0 */
119		u_int8_t  p_unused03;	/* reserved, must be 0 */
120		u_int32_t p_unused04;	/* reserved, must be 0 */
121		u_int32_t p_unused05;	/* reserved, must be 0 */
122		u_int32_t p_unused06;	/* reserved, must be 0 */
123		struct uuid p_type_uuid;/* mount type as UUID */
124		struct uuid p_stor_uuid;/* unique uuid for storage */
125	} d_partitions[MAXPARTITIONS64];/* actually may be more */
126};


> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

