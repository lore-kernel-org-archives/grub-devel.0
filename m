Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1COsil-0008Jm-0o
	for mharc-grub-devel@gnu.org; Tue, 02 Nov 2004 02:04:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1COsih-0008GW-Ql
	for grub-devel@gnu.org; Tue, 02 Nov 2004 02:04:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1COsif-0008E0-0H
	for grub-devel@gnu.org; Tue, 02 Nov 2004 02:04:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1COsie-0008CT-Pw
	for grub-devel@gnu.org; Tue, 02 Nov 2004 02:04:40 -0500
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1COsaJ-0004A6-G0
	for grub-devel@gnu.org; Tue, 02 Nov 2004 01:56:03 -0500
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 4DFDC4199; Tue,  2 Nov 2004 07:56:01 +0100 (CET)
Date: Tue, 2 Nov 2004 07:56:01 +0100
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041102065601.GA7820@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <238F4F30-2C82-11D9-8335-000A95A0560C@penguinppc.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <238F4F30-2C82-11D9-8335-000A95A0560C@penguinppc.org>
User-Agent: Mutt/1.5.6i
Subject: Re: partition map reorganization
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
X-List-Received-Date: Tue, 02 Nov 2004 07:04:45 -0000


I have just two questions. (I didn't see the code for a long time, so
I'm sory if I misunderstand something.)

> struct grub_partition_ops {
> 	grub_err_t (*iterate) (struct grub_disk *disk,
> 					int (*hook) (const grub_partition_t 
> 					partition));
> 	grub_partition_t (*probe) (struct grub_disk *disk, const char *str);
> 	char * (*get_name) (const grub_partition_t p);
> };
> 
> Impact to existing code can be minimized with wrappers like this:
> 
> static inline char *
> grub_partition_get_name (const grub_partition_t p)
> {
> 	return p->disk->ops->get_name (p);
> }

Do you want partition ops to be member of disk structure?

> struct grub_partition {
> 	unsigned long start;
> 	unsigned long len;
> 	unsigned int index;
> 	struct grub_disk_t disk;
> };

Umm, what about 'type' field? (To be sure that some generic partition is
the dos one.)


-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.83695513307



