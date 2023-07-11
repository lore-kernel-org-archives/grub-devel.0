Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qJDZW-0006Cx-NK
	for mharc-grub-devel@gnu.org; Tue, 11 Jul 2023 09:38:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cyan@cyano.uk>) id 1qJDZV-0006Bd-BI
 for grub-devel@gnu.org; Tue, 11 Jul 2023 09:38:29 -0400
Received: from jupiter.guys.cyano.uk ([45.63.120.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cyan@cyano.uk>) id 1qJDZT-0001dS-47
 for grub-devel@gnu.org; Tue, 11 Jul 2023 09:38:28 -0400
Message-ID: <84e90f38-bc75-3725-333e-a529fa60dfa1@cyano.uk>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cyano.uk; s=dkim;
 t=1689082639;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=i2tlz85CuZBw6C5xXos+0GQUjECQ0UOR49lrPOJDhZE=;
 b=s5IeYJSjZtbB4OP5sB6qOkQEu7QjNtkpqqtXtGck46Pnac2TJmaJZNvQ/tBlvlL7vYGxcS
 MbWSHkd+F41I5WhTdVAmuHEylKQcC+DMcSBiDgEPx29/4KhvVCqQFFf9CdIoupwX+uN0Nv
 admyIR5WHbHIVhLFr7jZeBvqiWFqduwhlNyyHlyG2JRFidYknd/ZjiytpDZeL4ZNndD06n
 AzgJodLqyGZfy1CspJE0n060uyEG5U0df67MN8yCJcueNXB8x+AzU72i5d97HrQQRLHHIK
 02mMCtbV6Jrg8sIHlvRDPFOpR2eAFW3VPFJJMWSMbREVw2DzauetUf4nE7PJAg==
Date: Tue, 11 Jul 2023 21:37:15 +0800
MIME-Version: 1.0
Subject: Re: How to detect the amount of RAM on non-EFI platforms?
Content-Language: en-US
To: grub-devel@gnu.org
References: <a91129c1-d459-bcce-83c9-2ccf8e214e5e@cyano.uk>
From: Cyan Yang <cyan@cyano.uk>
In-Reply-To: <a91129c1-d459-bcce-83c9-2ccf8e214e5e@cyano.uk>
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
X-List-Received-Date: Tue, 11 Jul 2023 13:38:29 -0000

Hi again,

On 2023/7/11 10:08, Cyan via Grub-devel wrote:

> static int
> traverse_mmap_hook (grub_uint64_t addr, grub_uint64_t size, grub_memory_type_t type,
>                     void *data __attribute__ ((unused)))
> {
>   total_mem_bytes += size;
> }
> 

I discovered a huge problem in my hook function: missing a return at the end of the hook function.
Without this return the hook function will execute only once. 
And, regions with type GRUB_MEMORY_RESERVED should be skipped. So the hook function body should look like this:

if (type != GRUB_MEMORY_RESERVED) {
  total_mem_bytes += size;
}
return GRUB_ERR_NONE;

After this change the result looks fine.

Regards,
Cinhi

