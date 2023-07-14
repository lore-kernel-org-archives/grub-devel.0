Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qK9QL-0001oD-Hp
	for mharc-grub-devel@gnu.org; Thu, 13 Jul 2023 23:24:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cyan@cyano.uk>) id 1qK9QJ-0001o3-ME
 for grub-devel@gnu.org; Thu, 13 Jul 2023 23:24:51 -0400
Received: from jupiter.guys.cyano.uk ([45.63.120.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cyan@cyano.uk>) id 1qK9QH-0008NJ-So
 for grub-devel@gnu.org; Thu, 13 Jul 2023 23:24:51 -0400
Message-ID: <812cd4da-9b3b-edbe-23e4-208bb4b5d926@cyano.uk>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cyano.uk; s=dkim;
 t=1689305020;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FpbEBaD0NCDmm35R62zR+GT6OcUR/07Du6LaQDVyHX8=;
 b=QFic6Tp7zq710aLt7jLbElY4Ir9c/cKxxwMGegaipS91W2mKrGDOfWIBjBQCcknr+TVKCb
 nB18uxl9KI5nt63Utq98dxhWV3rpAFdSVSIWe2c6BV8N34F/4UTWsivO2SUjJfPv9miD3I
 fQnPmho1ZzfyyTQZEd+yIm861W3b1N6o8pkTi9CArrT8U0R4O6QndDhW7hsMDB8qVpZBPc
 nK5we1rPzjRF24knSBkuDGoctMqsuHV1egoqK1XHp9I1zctdjfYRw+opb8gU7zxvGE8Kt0
 RQHWs9PelLY9Qs6W5bSfc3PZNXxoslZg7uKYXzy8GGITOBstDwVVZQn+Q3aU7w==
Date: Fri, 14 Jul 2023 11:23:31 +0800
MIME-Version: 1.0
Subject: Re: How to detect the amount of RAM on non-EFI platforms?
Content-Language: en-US
To: grub-devel@gnu.org
References: <a91129c1-d459-bcce-83c9-2ccf8e214e5e@cyano.uk>
 <84e90f38-bc75-3725-333e-a529fa60dfa1@cyano.uk>
 <20230713183845.fdijjaxm4vqdnmjj@tomti.i.net-space.pl>
From: Cyan <cyan@cyano.uk>
In-Reply-To: <20230713183845.fdijjaxm4vqdnmjj@tomti.i.net-space.pl>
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
X-List-Received-Date: Fri, 14 Jul 2023 03:24:51 -0000

Hi Daniel,

On 7/14/23 02:38, Daniel Kiper wrote:
> On Tue, Jul 11, 2023 at 09:37:15PM +0800, Cyan Yang via Grub-devel wrote:
>
> You are mixing enum and int types. The function should return 0 here.
>

Yes, the hook function should return zero instead of enum vaule
GRUB_ERR_NONE.


> Anyway, I think it would be nice if you could upstream this module.
> Potentially other people may find it useful.
>

Thanks for the suggestion, and yes I was planning to upstream this
module. However, a serious issue have been discovered during the initial
test, made me concerning that this way of presenting the amount of
physical memory should not be considered as the primary way:

When running on a VM it did not report the real amount of system memory.
A few hundred KiB of memory was left undetected, probably reserved by
firmware or hardware.

Here's an example, on a Virtualbox VM:

grub> phymem
The total system memory is 8191 MiB (8589539328 bytes).

while allocated RAM for the VM is 8192MiB (8589934592 Bytes).

Users usually expect the real amount, which should be a multiple of e.g.
2MiB or even bigger. My code[1] is currently rounding the result to the
closest multiple of 2MiB or 128MiB, which depends on platform. The
number is totally an assumption, and there's a chance that some systems
can reserve more than that.

So basically there are two options:

1. We detect the amount of system memory by traversing the GRUB memory
map, return it as is, do not process the result. Downside of this is,
that users who write scripts should pay attention to the possible
"cutout", to avoid using a multiple of 1MiB while doing comparisons:

# This should be avoided if we choose the first option
if [ $total_mem -lt 8192 ] ; then
	
2. Provide a more accurate way of detecting the amount of physical
memory. Downside of this is there will be more code to write, and more
lot more work to do, as the detection logic probably is platform dependent.

Thanks,
Cinhi

[1]: https://github.com/AOSC-Dev/grub/tree/grub-2.06-aosc

