Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cs0By-0003Pb-Lx
	for mharc-grub-devel@gnu.org; Fri, 21 Jan 2005 09:55:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cs0Bk-0003LT-Pl
	for grub-devel@gnu.org; Fri, 21 Jan 2005 09:55:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cs0Bb-0003Eo-CK
	for grub-devel@gnu.org; Fri, 21 Jan 2005 09:54:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cs0Ba-0003BG-TI
	for grub-devel@gnu.org; Fri, 21 Jan 2005 09:54:54 -0500
Received: from [32.97.182.143] (helo=e3.ny.us.ibm.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1Crzw4-0000KW-A5
	for grub-devel@gnu.org; Fri, 21 Jan 2005 09:38:52 -0500
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by e3.ny.us.ibm.com (8.12.10/8.12.10) with ESMTP id j0LEcp7j005151
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 09:38:51 -0500
Received: from d01av04.pok.ibm.com (d01av04.pok.ibm.com [9.56.224.64])
	by d01relay02.pok.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j0LEcpql221410
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 09:38:51 -0500
Received: from d01av04.pok.ibm.com (loopback [127.0.0.1])
	by d01av04.pok.ibm.com (8.12.11/8.12.11) with ESMTP id j0LEcpXw008657
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 09:38:51 -0500
Received: from [192.168.0.3] (sig-9-65-60-120.mts.ibm.com [9.65.60.120])
	by d01av04.pok.ibm.com (8.12.11/8.12.11) with ESMTP id j0LEcoDF008296
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 09:38:51 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87y8enezue.fsf@marco.marco-g.com>
References: <1D080FCA-64FE-11D9-B21C-000A95A0560C@penguinppc.org>
	<200501181636.09127.okuji@enbug.org>
	<B018C3A0-69BD-11D9-8405-000A95A0560C@penguinppc.org>
	<200501191106.58793.okuji@enbug.org>
	<E15C7179-6B54-11D9-B730-000A95A0560C@penguinppc.org>
	<87y8enezue.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <23A561F0-6BBA-11D9-B02D-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Fri, 21 Jan 2005 08:38:39 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
Subject: Re: device syntax again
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
X-List-Received-Date: Fri, 21 Jan 2005 14:55:15 -0000

On Jan 21, 2005, at 6:22 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> The 'alias' suggestion is not bad, but it is one extra annoyance. "You
>> can use Open Firmware device names in GRUB, unless they contain a
>> comma. If they contain a comma, you must create an alias first." I see
>> that as an implementation detail that users shouldn't have to think
>> about.
>
> Right.  But if you allow a comma, you'll create an ugly exception and
> I think the code shared between the archs get really ugly because of
> this.

Yes, we're impacting users because doing the right thing would be 
difficult.

I agree that a non-trivial amount of code would need to change, but 
there is perhaps a simpler alternative: choosing a separator character 
for each architecture that is guaranteed by spec to be ok. For example:
	#define GRUB_DEVICE_SEPARATOR ',' // x86
	#define GRUB_DEVICE_SEPARATOR '|' // Open Firmware

-Hollis



