Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qJ2nv-0002V3-VR
	for mharc-grub-devel@gnu.org; Mon, 10 Jul 2023 22:08:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cyan@cyano.uk>) id 1qJ2nu-0002Uu-AT
 for grub-devel@gnu.org; Mon, 10 Jul 2023 22:08:38 -0400
Received: from jupiter.guys.cyano.uk ([45.63.120.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cyan@cyano.uk>) id 1qJ2no-0007BX-To
 for grub-devel@gnu.org; Mon, 10 Jul 2023 22:08:34 -0400
Message-ID: <a91129c1-d459-bcce-83c9-2ccf8e214e5e@cyano.uk>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cyano.uk; s=dkim;
 t=1689041308;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=hgoYyk15gcDDdqKY7Tbmguak0VZDaYLsWL7PD91cfLU=;
 b=UdH7IlNf8+/vraJf5Pevnhqj/ZO87ojyyb8p8KLFE8l2KHHv2u+3rtZ2O3zXJxK1xm8S5q
 a2W3PTibp0aIE/WRW9tblaA8mnEQDJCIYOydrmLZ4Npi0fIpdAsLv8/Bs1oW7AWYUTqMeb
 FVkVKg0ZXRePzg1KHoNTII+ToeRTBdvDS2p6vAtnR58ehkfeshGV1NWBH3q8CPoKejqt+s
 tl2I4HWss8DjrhsmM90pzqSKtGkvLiPyFlaoLra2dIie+S7fD7Q27y5+PRBCwXzgqwOGP+
 XbAxz/2Z5kO8sYvrrtRapCNYUrThEI6zMWrJxctuEKjcynAB4oBFlcJ+0kL/Fg==
Date: Tue, 11 Jul 2023 10:08:19 +0800
MIME-Version: 1.0
Content-Language: en-US
To: grub-devel@gnu.org
From: Cyan <cyan@cyano.uk>
Subject: How to detect the amount of RAM on non-EFI platforms?
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Authentication-Results: jupiter.guys.cyano.uk;
 auth=pass smtp.mailfrom=cyan@cyano.uk
X-Spamd-Bar: /
Received-SPF: pass client-ip=45.63.120.176; envelope-from=cyan@cyano.uk;
 helo=jupiter.guys.cyano.uk
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 11 Jul 2023 02:08:38 -0000

Hi,

I am modifying GRUB for a Linux LiveOS, which boots into separate images depends on
how much RAM presents on the system. GRUB has a memory map initialized, so I think
it is relatively easy to do so.

However, I discovered this method only works on EFI systems, if I load it on i386-pc
(not a real i386 PC, just using BIOS to boot), the memory usage returns 0.

Here's my code[1]:

grub-core/commands/phymem.c

grub_uint64_t total_mem_bytes = 0ULL;

static int
traverse_mmap_hook (grub_uint64_t addr, grub_uint64_t size, grub_memory_type_t type,
                    void *data __attribute__ ((unused)))
{
  total_mem_bytes += size;
}

grub_err_t
grub_cmd_phymem (...) {
	grub_mmap_iterate (traverse_mmap_hook, NULL);
}

Then I convert the integer into a string and export to the environment variables,
and print it out.

On EFI systems, I can get the correct amount of system memory:

grub> insmod phymem
grub> phymem
The total system memory is 16384 MiB.

However on BIOS systems, the result is zero:

grub> insmod phymem
grub> phymem
The total system memory is 0 MiB.

So, how can I detect the amount if RAM on non-EFI systems? If I recalled it right,
GRUB can boot kernels which complies with Multiboot specification, so the memory
info should be always present. If I missed something, please point it out.

Thanks,
Cinhi Young

