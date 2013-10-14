Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVoSd-0004Lu-BL
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 16:09:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38836)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VVoSW-0004Ld-MM
	for grub-devel@gnu.org; Mon, 14 Oct 2013 16:09:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VVoSR-0003su-AR
	for grub-devel@gnu.org; Mon, 14 Oct 2013 16:09:44 -0400
Received: from smtp.volny.cz ([2001:4de8:71c:62::33]:34117)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VVoSQ-0003sT-Ve
	for grub-devel@gnu.org; Mon, 14 Oct 2013 16:09:39 -0400
Received: from [10.81.212.58] (37-48-38-104.tmcz.cz [37.48.38.104])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested) (Authenticated sender: starous)
	by smtp.volny.cz (Postfix) with ESMTPSA id CE5BF260C00
	for <grub-devel@gnu.org>; Mon, 14 Oct 2013 22:09:34 +0200 (CEST)
Message-ID: <525C4F7C.9000409@volny.cz>
Date: Mon, 14 Oct 2013 22:09:32 +0200
From: =?windows-1252?Q?Ale=9A_Nesrsta?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130922 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: EHCI handoff & AMI BIOS EHCI Handoff support.
References: <BBCDB0B9B472124D9EED8CB900AA04CA1F92A97B@corpappl747.corp.saab.se>
In-Reply-To: <BBCDB0B9B472124D9EED8CB900AA04CA1F92A97B@corpappl747.corp.saab.se>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:4de8:71c:62::33
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 14 Oct 2013 20:09:50 -0000

Hi Christian,

yes, I have seen such BIOS feature somewhere some time ago.
I think the best workaround is to disable this feature... :-)
Of course, if you have installed some OS without proper support of EHCI 
handoff, you cannot do this - but, from the opposite side, do you need 
GRUB in this case?
You are doing something little bit exotic, doesn't? :-)
(OK, it may happen e.g. in the case when you do some emergency/rescue 
boot from CD-ROM or USB on machine with some older OS.)


More seriously (if I good understood your e-mail...):

I am not sure that proposed change(s) will help. Did you try it?
BIOS probably will not expect that the OS will "touch"/use the USBLEGSUP 
register in this case.
There is also the question, if the USBLEGSUP ownership is really set to 
OS at the BIOS usage time when EHCI handoff feature is enabled.
 From the opposite side - proposed EHCI code change(s) will probably 
don't cause any harm on other "normal" machines - but, to be sure, I 
recommend to test first it on some different machines.


 From my point of view - my guess:
If this feature is enabled, BIOS have to detect the moment when 
"somebody else" accessed EHCI - to "unlink" BIOS from EHCI. So, I think 
we should first have to know the answer of the question: how the BIOS 
detects that OS wants to use EHCI - ?
And, additionally - does it all BIOSes in the same way?

Could be the OS access detection done e.g. by BIOS SMI - ? If yes, then 
we probably should to do some access to EHCI register(s) first with SMI 
enabled and wait if happens some BIOS-itself handoff - ???
But such code may be possibly dangerous and should be used only in 
related cases - can we reliably detect such case?

I am afraid we cannot do anything useful if we don't have more detailed 
information about this BIOS feature. (Maybe we can try to look inside 
Linux EHCI driver if there is solved such case - ? There is lot of 
"quirks" - but I didn't mentioned something like "BIOS handoff support" 
there in past...)

BR,
Ales

On 10/14/13 09:58, Melki Christian (consultant) wrote:
> Hi.
>
> Im having trouble on one machine which has an AMI-BIOS with a function called "EHCI Handoff support". Sometimes the machine hangs in usb controller init.
> Technically I think the function is meant to support OS without proper handoff support (windows xp pre sp2 or something). The problem is that I dont know how they do it.
> USB Legacy support is meant to be disabled once OS gets EHCI control otherwise all hell will break loose with two drivers managing one EHCI controller.
> This function (I think) makes BIOS set OS_OWNED bit and release the control once it thinks someone is trying to manage the controller besides BIOS.
> The problem (again, I think) is that GRUB does not do anything if the OS_OWNED flag is set thereby sending no signal at all, relying on BIOS getting it right to stop playing with the controller.
> A solution would be in EHCI initialization instead of doing:
>
> if (usblegsup & GRUB_EHCI_BIOS_OWNED)
>
> it should be:
>
> if (usblegsup & (GRUB_EHCI_BIOS_OWNED || GRUB_EHCI_OS_OWNED))
>
> because technically, GRUB is running and nothing really should matter.
> We could even do:
>
> if (usblegsup) { ...}
>
> Because all cases are the same. We need to send a signal, no matter the state of the current settings.
> The relevant part is to test the settings once the signal has been sent, it should contain GRUB_EHCI_OS_OWNED only.
> But I think we cannot ignore to write the register even if it's already set because of the above specified function.
>
> regards,
> Christian
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

