Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CgQVo-0001AY-D0
	for mharc-grub-devel@gnu.org; Mon, 20 Dec 2004 11:35:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CgQVe-00019L-Bb
	for grub-devel@gnu.org; Mon, 20 Dec 2004 11:35:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CgQVb-000187-1p
	for grub-devel@gnu.org; Mon, 20 Dec 2004 11:35:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CgQVZ-00016U-TZ
	for grub-devel@gnu.org; Mon, 20 Dec 2004 11:35:42 -0500
Received: from [209.86.89.66] (helo=smtpauth06.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CgQIN-0005u2-Gw
	for grub-devel@gnu.org; Mon, 20 Dec 2004 11:22:03 -0500
Received: from [63.246.184.92] (helo=[10.0.0.2])
	by smtpauth06.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CgQIM-0008IN-Ag
	for grub-devel@gnu.org; Mon, 20 Dec 2004 11:22:02 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87r7lm0yzk.fsf@marco.marco-g.com>
References: <87r7lm0yzk.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <45EF81AC-52A3-11D9-9076-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 20 Dec 2004 10:21:59 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79a64d2dcc950a5b233407542f89de1d2f350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: Module support for the PPC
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
X-List-Received-Date: Mon, 20 Dec 2004 16:35:48 -0000

On Dec 19, 2004, at 3:17 PM, Marco Gerards wrote:
> --- kern/dl.c	4 Apr 2004 13:46:01 -0000	1.7
> +++ kern/dl.c	19 Dec 2004 21:15:02 -0000
> @@ -479,6 +479,20 @@ grub_dl_unref (grub_dl_t mod)
>    return --mod->ref_count;
>  }
>
> +static void
> +grub_dl_flush_cache (grub_dl_t mod)
> +{
> +  grub_dl_segment_t seg;
> +  grub_dl_segment_t segn;
> +
> +  for (seg = mod->segment; seg; seg = segn)
> +    {
> +      segn = seg->next;
> +      grub_free (seg->addr);
> +      grub_arch_dl_sync_caches (seg->addr, seg->size);
> +    }
> +}
> +

That for loop confuses me. Couldn't it be written as
	for (seg = mod->segment; seg; seg = seg->next)
?

Also, I'm not sure why grub_free is here. Is that intentional?

Unrelated, I don't like naming the function "grub_arch_dl_sync_caches", 
since it has nothing to do dl code really; that's just the only user 
right now. I'd prefer "grub_arch_sync_caches".

Other than that, looks fine to me, and I hope we can get this checked 
in soon for some holiday hacking. :)

-Hollis



