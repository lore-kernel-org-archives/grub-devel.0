Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KV0Yu-0002KC-Uc
	for mharc-grub-devel@gnu.org; Mon, 18 Aug 2008 04:58:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KV0Ys-0002Iv-Tk
	for grub-devel@gnu.org; Mon, 18 Aug 2008 04:58:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KV0Yr-0002IC-PK
	for grub-devel@gnu.org; Mon, 18 Aug 2008 04:58:02 -0400
Received: from [199.232.76.173] (port=36172 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KV0Yr-0002I5-9Y
	for grub-devel@gnu.org; Mon, 18 Aug 2008 04:58:01 -0400
Received: from zoltar.telenet-ops.be ([195.130.132.57]:59235)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <guy.forssman@telenet.be>) id 1KV0Yr-0005ZL-J9
	for grub-devel@gnu.org; Mon, 18 Aug 2008 04:58:01 -0400
Received: from nocme1bl6.telenet-ops.be (nocme1bl6.telenet-ops.be
	[195.130.136.40])
	by zoltar.telenet-ops.be (Postfix) with ESMTP id 64C0140EA
	for <grub-devel@gnu.org>; Mon, 18 Aug 2008 10:57:59 +0200 (CEST)
Received: from nocme1bl6.telenet-ops.be (localhost.localdomain [127.0.0.1])
	by nocme1bl6.telenet-ops.be (Postfix) with ESMTP id 608F647E6F
	for <grub-devel@gnu.org>; Mon, 18 Aug 2008 10:57:59 +0200 (CEST)
From: "Guy Forssman" <guy.forssman@telenet.be>
To: "The development of GRUB 2" <grub-devel@gnu.org>
Importance: Normal
Sensitivity: Normal
Message-ID: <W49770318989831219049879@nocme1bl6.telenet-ops.be>
X-Originating-IP: [193.191.219.80]
X-Forwarded-For: [10.120.17.55]
Date: Mon, 18 Aug 2008 08:57:59 +0000
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re:  [PATCH] cleanup in EFI Linux loader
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
X-List-Received-Date: Mon, 18 Aug 2008 08:58:03 -0000

Hi Robert,

I don't have real apple gear, but I can boot already EFI on a GPT partition on my PC laptop....
If you would like me tot test, please tell me how to proceed

Guy Forssman
>----- Oorspronkelijk bericht -----
>Van: Robert Millan [mailto:rmh@aybabtu.com]
>Verzonden: zondag, augustus 17, 2008 10:42 PM
>Aan: grub-devel@gnu.org
>Onderwerp: Re: [PATCH] cleanup in EFI Linux loader
>
>On Sun, Aug 17, 2008 at 10:35:38PM +0200, Robert Millan wrote:
>> -  grub_printf ("   [Linux-EFI, setup=0x%x, size=0x%x]\n",
>> +  grub_printf ("   [Linux, setup=0x%x, size=0x%x]\n",
>
>I looked at the other Linux loaders, and to be consistent this would have to
>be "Linux-bzImage" instead.  I propose using that then.
>
>-- 
>Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
>
>
>_______________________________________________
>Grub-devel mailing list
>Grub-devel@gnu.org
>http://lists.gnu.org/mailman/listinfo/grub-devel
>
>




