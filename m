Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1COpng-0006Bq-Cs
	for mharc-grub-devel@gnu.org; Mon, 01 Nov 2004 22:57:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1COpnd-0006Bk-Vp
	for grub-devel@gnu.org; Mon, 01 Nov 2004 22:57:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1COpnd-0006BY-He
	for grub-devel@gnu.org; Mon, 01 Nov 2004 22:57:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1COpnd-0006BV-CK
	for grub-devel@gnu.org; Mon, 01 Nov 2004 22:57:37 -0500
Received: from [207.217.120.254] (helo=invasion.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1COpfQ-0001j3-KG
	for grub-devel@gnu.org; Mon, 01 Nov 2004 22:49:08 -0500
Received: from [63.246.184.92] (helo=[10.0.0.2])
	by invasion.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1COpfO-0008S3-SF
	for grub-devel@gnu.org; Mon, 01 Nov 2004 19:49:06 -0800
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <238F4F30-2C82-11D9-8335-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 1 Nov 2004 21:49:03 -0600
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec791ab08f0d5fc3b8c4397a5f0bea5d4786350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: partition map reorganization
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
X-List-Received-Date: Tue, 02 Nov 2004 03:57:38 -0000

I'm working on supporting more than one partition map per architecture. 
Currently, x86 builds use disk/i386/pc/partition.c, and PPC builds use 
disk/powerpc/ieee1275/partition.c. Both provide identically-named 
functions for architecture-neutral code (e.g. grub_partition_iterate). 
Additionally, Apple partition code deals with things it shouldn't (e.g. 
dos_type), so we can see that some abstraction is needed here.

In order to support both partition types (and potentially more, should 
the need arise) in the same binary, I'm introducing a "partition_ops" 
structure to struct grub_disk, which contains a couple function 
pointers that are set as appropriate at grub_disk_open time. There is 
one ops structure per partition map type (i.e. DOS and Apple right 
now).

struct grub_partition_ops {
	grub_err_t (*iterate) (struct grub_disk *disk,
					int (*hook) (const grub_partition_t partition));
	grub_partition_t (*probe) (struct grub_disk *disk, const char *str);
	char * (*get_name) (const grub_partition_t p);
};

Impact to existing code can be minimized with wrappers like this:

static inline char *
grub_partition_get_name (const grub_partition_t p)
{
	return p->disk->ops->get_name (p);
}

Everything is going ok, but as the first step I'd like to make sure 
this idea is acceptable. Neutral code only uses a couple fields of 
struct grub_partition, so I would like to break the current struct 
grub_partition in two: a generic partition (i.e. what describes a disk 
partition in general) and a DOS-specific partition:

struct grub_partition {
	unsigned long start;
	unsigned long len;
	unsigned int index;
	struct grub_disk_t disk;
};

struct grub_dos_part {
	struct grub_partition generic;
	unsigned long offset;
	unsigned long ext_offset;
	int dos_part;
	int bsd_part;
	int dos_type;
	int bsd_type;
}

The generic grub_partition needs to be embedded in grub_dos_part so 
that neutral code can use a grub_partition pointer and then the 
map-specific code (e.g. grub_partition_get_name) can convert back to 
the grub_dos_part pointer.

It's not all ready for submission yet, but the struct division could go 
in first, to try to commit smaller incremental patches rather than one 
massive one. Is this ok?

-Hollis



