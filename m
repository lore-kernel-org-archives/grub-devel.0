Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fBorZ-0007WE-Pl
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2018 17:55:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50082)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fBorX-0007W1-Ak
	for grub-devel@gnu.org; Thu, 26 Apr 2018 17:55:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fBorU-0002uf-9C
	for grub-devel@gnu.org; Thu, 26 Apr 2018 17:55:35 -0400
Received: from genode.genode-labs.com ([94.130.141.228]:47770)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fBorT-0002uI-VD
	for grub-devel@gnu.org; Thu, 26 Apr 2018 17:55:32 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=genode-labs.com; s=2018-03; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:MIME-Version:Date:Message-ID:From:References:Cc:To:Subject:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=/g36fLxgBEHbXUDap6YnOQW/m8UP7MnAw2E5v6kcBcs=;
	b=nkLd0sNBvKm+H+zAeryw1SKk9J
	9jIALZMyWvcJeuOxjSnAp4nc2Ot92/9Q5Igd9vFNDMpwKBooOi7k46rUqc9Vvw8shMP2SA0sioIxI
	It2VR3ex8O4ZEU6Rcx9ylEaSQnZOPCjNketPzdGS9pLn9Vte5Zyv/H6BiGI2kh9t1Sb/n+PRpUWMi
	Gavp6u1VLOBYulAIR8fqiP4BNj0MrH+utxe0ZA4N3cokzUaYXUZHBOJgqy9oLWcEeX+0J7x40BNtJ
	pirFxvTzkAVAa/JNrEjjSRA8ZHaYNuwGrdzI/GRa/lShNAV7Xvs0asaftTytqVHG8SGWTB/E14bni
	Ykk8SRcw==;
Received: by genode.genode-labs.com (Exim 4.89) with esmtpsa
	(TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fBorP-000399-K6 ; Thu, 26 Apr 2018 23:55:28 +0200
Subject: Re: Multiboot ELF segment handling patch
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <bff37177-f1b5-d1b2-aef4-622634d9d7fc@genode-labs.com>
	<20180406122809.GA22814@router-fw-old.local.net-space.pl>
	<a2b0cff0-df48-20cc-7349-16e579f798b8@genode-labs.com>
	<20180417194011.GI21283@router-fw-old.local.net-space.pl>
	<ab777b5a-3c79-b08b-0b6b-a3692183ff2b@genode-labs.com>
	<20180424104257.GC13459@router-fw-old.local.net-space.pl>
From: Alexander Boettcher <alexander.boettcher@genode-labs.com>
Message-ID: <ad0c869e-ac97-eaab-7413-166a487adb41@genode-labs.com>
Date: Thu, 26 Apr 2018 23:55:22 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180424104257.GC13459@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Spam_score: 0.0
X-Spam_score_int: 0
X-Spam_bar: /
X-Spam_report: NO_RELAYS=-0.001,URIBL_BLOCKED=0.001
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 94.130.141.228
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
X-List-Received-Date: Thu, 26 Apr 2018 21:55:36 -0000

On 24.04.2018 12:42, Daniel Kiper wrote:
> On Mon, Apr 23, 2018 at 08:26:34PM +0200, Alexander Boettcher wrote:
>> On 17.04.2018 21:40, Daniel Kiper wrote
>>>> The overriden memory may contain device memory (vga text mode e.g.), which
>>>> leads to strange boot behaviour.
>>>
>>> Have you been able to take a look at memory allocator/relocator code why
>>> this happened?
>>
>> for me it looks like, that either already
>> grub_relocator_alloc_chunk_addr or at latest
>> grub_relocator_prepare_relocs should bail out with an error, if the
>> memory range of the VGA memory (0xa0000 ++) is covered.
> 
> Exactly!
> 
>> What I don't know, respectively didn't found in the code, how and where
>> this information about this VGA text memory area is excluded/reserved
>> from the allocator/reallocator. Maybe you can give me a hint ?
> 
> I have skimmed through the code and I think that you should take
> a look at grub-core/kern/i386/pc/init.c, grub-core/kern/mm.c and
> grub-core/lib/relocator.c. At first sight it looks that
> grub-core/kern/i386/pc/init.c:grub_machine_init() is the
> most interesting thing.
> 
> I hope that helps. If you have further questions drop me a line.
> 
> Thank you for taking a stab at this.

The whole lower 1M physical memory is reserved and not available for use
(done by grub-core/kern/i386/pc/init.c), but effectively ignored by
grub_relocator_alloc_chunk_addr for the non relocatable case during
multiboot segment load.

The adjust_limits call in grub_relocator_alloc_chunk_addr mainly sets
the min_addr to 0 and max_addr to end of physical memory. So
grub_relocator_alloc_chunk_addr will ever find a piece of (higher)
memory, mainly ignoring the target address (which is reserved, e.g.
below 1M).

The showcase code snippet below catches the case now. I don't know
whether it is correct nor do I like it ...

What do you think ?


Alex


--- a/grub-core/lib/relocator.c
+++ b/grub-core/lib/relocator.c
@@ -1226,7 +1237,7 @@ adjust_limits (struct grub_relocator *rel,
 grub_err_t
 grub_relocator_alloc_chunk_addr (struct grub_relocator *rel,
 				 grub_relocator_chunk_t *out,
-				 grub_phys_addr_t target, grub_size_t size)
+				 grub_phys_addr_t target, grub_size_t size, int relocatable)
 {
   struct grub_relocator_chunk *chunk;
   grub_phys_addr_t min_addr = 0, max_addr;
@@ -1250,6 +1263,10 @@ grub_relocator_alloc_chunk_addr (struct
grub_relocator *rel,
 		(unsigned long long) min_addr, (unsigned long long) max_addr,
 		(unsigned long long) target);

+  if (!relocatable &&
+      !malloc_in_range (rel, target, target + size, 1, size, chunk, 0, 1))
+    return grub_error (GRUB_ERR_BUG, "target memory not available");
+
   do
     {
       /* A trick to improve Linux allocation.  */

-- 
Alexander Boettcher
Genode Labs

http://www.genode-labs.com - http://www.genode.org

Genode Labs GmbH - Amtsgericht Dresden - HRB 28424 - Sitz Dresden
Geschäftsführer: Dr.-Ing. Norman Feske, Christian Helmuth

