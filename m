Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KL0Kl-0002u8-8c
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 14:42:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KL0Kk-0002u3-F7
	for grub-devel@gnu.org; Mon, 21 Jul 2008 14:42:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KL0Ki-0002tr-Ov
	for grub-devel@gnu.org; Mon, 21 Jul 2008 14:42:05 -0400
Received: from [199.232.76.173] (port=45535 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KL0Ki-0002to-H4
	for grub-devel@gnu.org; Mon, 21 Jul 2008 14:42:04 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:33943)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KL0Kh-0006Rg-3C
	for grub-devel@gnu.org; Mon, 21 Jul 2008 14:42:03 -0400
Received: by ti-out-0910.google.com with SMTP id u5so802390tia.10
	for <grub-devel@gnu.org>; Mon, 21 Jul 2008 11:42:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=gC7IHgv70n3DfrPQbFKMnoVMDEMyEFCW1bXPwwKNT9M=;
	b=Yt69QVe2ngrj8/Rp30xCcUuzdW+X6CdtknQcqSKhHy7vQRz0Vw1kuhBVJwmkjomIOi
	+/HyivjLea4aD9trdP2EaT13fTjoc1XcSjFK2lq2Kwk+z5AWghMxMqhqIJrPUhY6osWF
	NW3zFkXplVGvw506P4MMQL0N2XufhxbdLW/j8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=SCmbn6ZT6CiM9Oxo9HFMe3XMzdcqnH8WvMlakP8HSEYaoZBW/aiHIDuQKaPmJ4A+Bz
	gdVZFTDXxGtOAYZ0me/JpRi6AtSndR35oQ8kJnhq9VQqkTf5xVvzXfe8tFCuwl5z099p
	hWVLNPi4t1/yUKiEZ4EjahyO7acs9w1T/mdCI=
Received: by 10.110.28.15 with SMTP id b15mr4057284tib.26.1216665721205;
	Mon, 21 Jul 2008 11:42:01 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 21 Jul 2008 11:42:01 -0700 (PDT)
Message-ID: <ca0f59980807211142g1df85ab2m85a724c9bce73277@mail.gmail.com>
Date: Tue, 22 Jul 2008 02:42:01 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807211103y1617a6d2k8ba95c08d1267d97@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807061729s1c0c0ea4se8558e1cac7f8ed6@mail.gmail.com>
	<873am4ias5.fsf@xs4all.nl>
	<ca0f59980807201323m72cd2765x8df9542a214da37c@mail.gmail.com>
	<87mykbgnbm.fsf@xs4all.nl>
	<ca0f59980807211103y1617a6d2k8ba95c08d1267d97@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Idea: elimination of the normal mode (revised version)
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
X-List-Received-Date: Mon, 21 Jul 2008 18:42:06 -0000

On Tue, Jul 22, 2008 at 2:03 AM, Bean <bean123ch@gmail.com> wrote:
> Your idea seems fine, but there is a slightly efficiency issue. For
> example, when we need to call a function in the handler, we need to
> acquire it using name. We need to do this in every call, as the
> handler could be changed next time.
>
> My suggestion is to use function pointer instead of name, for example,
>
> grub_handler_register (&grub_handler_input_head, my_handler);
>
> Then we can always use grub_handler_input_head->getkey() to read a key.
>
> The drawback is that we need to define grub_handler_**_head as global variable.
>

Hi,

Ok, I come up with a mixed solution. We can still register handler
using string, like this:

grub_handler_register ("input", my_input_handler);

We don't need grub_handler_add. Whenever it sees a new string,
grub_handler_register would create a item in the handler table.

To get the handler, we use:

grub_get_handler ("input", &local_input_handler_head);

The handler is managed as linked list, the head always points to
current selection, so we can use local_input_handler_head to call the
handler function.

To reduce unnecessary grub_get_handler calls, we export important
handler head as global variable, for example, we can use the following
in grub_main:

grub_get_handler ("input", &grub_input_handler_head);
grub_get_handler ("output", &grub_output_handler_head);
...

Other modules can use grub_input_handler_head directly to access input
handlers, but for custom handler such as "foo", they need to use
grub_get_handler to get the handler pointer.

-- 
Bean


