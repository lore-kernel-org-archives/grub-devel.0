Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CroyH-00061F-2F
	for mharc-grub-devel@gnu.org; Thu, 20 Jan 2005 21:56:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CroyB-0005z1-M0
	for grub-devel@gnu.org; Thu, 20 Jan 2005 21:56:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Croy4-0005wC-Lk
	for grub-devel@gnu.org; Thu, 20 Jan 2005 21:56:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Croy4-0005rx-G9
	for grub-devel@gnu.org; Thu, 20 Jan 2005 21:56:12 -0500
Received: from [209.86.89.64] (helo=smtpauth04.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CroVo-0007J8-RS
	for grub-devel@gnu.org; Thu, 20 Jan 2005 21:27:00 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth04.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CroVn-0001PJ-IQ
	for grub-devel@gnu.org; Thu, 20 Jan 2005 21:26:59 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <41EFF9A9.5080109@list.ru>
References: <E1CpUhp-000IYX-00.grub-devel-bounces+serbinenko-vova=list-ru-gnu-org@mx11.mail.ru>	<87acr5ccq4.fsf@yahoo.it>
	<41EFE5F9.2020202@list.ru> <200501201856.47799.okuji@enbug.org>
	<41EFF9A9.5080109@list.ru>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <EDB2BAAC-6B53-11D9-B730-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 20 Jan 2005 20:26:59 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79b2b39b4d94aec405fd236a2535b6478d350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: Pre-alpha scripting engine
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
X-List-Received-Date: Fri, 21 Jan 2005 02:56:21 -0000

On Jan 20, 2005, at 12:34 PM, Serbinenko Vladimir wrote:

> Yoshinori K. Okuji wrote:
>
>> If your intention is to make your scripting engine standard in GRUB, 
>> I'd recommend considering what you really want to do with a scripting 
>> language under GRUB. IIRC, you haven't described what your motivation 
>> is.
>>
> My motivation is an automatisation of booting e.g. run different 
> commands depending on circumstances (time, system crash, wake-on-..., 
> undoing booting preparation(hide,unhide,...))

I'm also curious about this. Could you provide some easily understood 
examples (in the syntax of your choosing)? What I mean is: if your 
ideal script engine were already part of GRUB, what scripts would you 
use with it? Don't just describe them; instead put them into an email.

-Hollis



