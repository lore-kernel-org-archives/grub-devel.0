Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CP0RX-0000dz-Ad
	for mharc-grub-devel@gnu.org; Tue, 02 Nov 2004 10:19:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CP0RV-0000cr-Tg
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:19:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CP0RV-0000c2-2Z
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:19:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CP0RU-0000bz-VL
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:19:29 -0500
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CP0J0-00055T-7y
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:10:42 -0500
Received: from [63.246.184.92] (helo=[10.0.0.2])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CP0J0-0003uR-0H
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:10:42 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <20041102065601.GA7820@artax.karlin.mff.cuni.cz>
References: <238F4F30-2C82-11D9-8335-000A95A0560C@penguinppc.org>
	<20041102065601.GA7820@artax.karlin.mff.cuni.cz>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <5B626A3A-2CE1-11D9-8335-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 2 Nov 2004 09:10:39 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79fbbce9d0308b3e403affe8f1092888d0350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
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
X-List-Received-Date: Tue, 02 Nov 2004 15:19:30 -0000

On Nov 2, 2004, at 12:56 AM, Tomas Ebenlendr wrote:
>
> I have just two questions. (I didn't see the code for a long time, so
> I'm sory if I misunderstand something.)
>
>> struct grub_partition_ops {
>> 	grub_err_t (*iterate) (struct grub_disk *disk,
>> 					int (*hook) (const grub_partition_t
>> 					partition));
>> 	grub_partition_t (*probe) (struct grub_disk *disk, const char *str);
>> 	char * (*get_name) (const grub_partition_t p);
>> };
>>
>> Impact to existing code can be minimized with wrappers like this:
>>
>> static inline char *
>> grub_partition_get_name (const grub_partition_t p)
>> {
>> 	return p->disk->ops->get_name (p);
>> }
>
> Do you want partition ops to be member of disk structure?

Yes. A disk has a particular partition map format.

>> struct grub_partition {
>> 	unsigned long start;
>> 	unsigned long len;
>> 	unsigned int index;
>> 	struct grub_disk_t disk;
>> };
>
> Umm, what about 'type' field? (To be sure that some generic partition 
> is
> the dos one.)

I don't understand what you mean, can you provide an example of how it 
would be used by arch-neutral code? If you're thinking of something 
like this:
	switch (p->type) {
		case DOS_PARTITION:
			name = dos_get_name(p);
			break;
		case APPLE_PARTITION:
			name = apple_get_name(p);
			break;
	}
... then that is much better handled by calling through the disk->ops 
function pointers:
	name = grub_partition_get_name(p);

Also consider that an Apple partition map entry has a 32-character 
"type" field. How would you represent that as an integer (which I think 
is what you're requesting)?

-Hollis



