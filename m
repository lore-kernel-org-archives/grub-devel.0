Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlMo0-00086G-Ow
	for mharc-grub-devel@gnu.org; Sun, 22 Mar 2009 08:29:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlMnz-00085x-HA
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:29:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlMnu-00084n-Ty
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:29:31 -0400
Received: from [199.232.76.173] (port=39213 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlMnu-00084k-Re
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:29:26 -0400
Received: from aybabtu.com ([69.60.117.155]:51860)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LlMnu-0003RY-IF
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:29:26 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LlMeb-0004I5-JI
	for grub-devel@gnu.org; Sun, 22 Mar 2009 13:19:50 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LlMnr-0001gG-SW
	for grub-devel@gnu.org; Sun, 22 Mar 2009 13:29:23 +0100
Date: Sun, 22 Mar 2009 13:29:23 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090322122923.GA2005@thorin>
References: <49A50DA2.20604@netsyncro.com> <200903150610.40823.okuji@enbug.org>
	<ca0f59980903142252i772f8725x2f39df8ea997d977@mail.gmail.com>
	<200903221601.36503.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200903221601.36503.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Migrating to GRUB 2 in Debian (Re: Interesting GSoC project
	ideas for 09)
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
X-List-Received-Date: Sun, 22 Mar 2009 12:29:31 -0000

On Sun, Mar 22, 2009 at 04:01:35PM +0900, Yoshinori K. Okuji wrote:
> 
> I will work towards this direction. I will first fix up the sector handling 
> and change the format to plain text. Naming changes are quite trivial, so 
> they can be done later.

I notice some changes went in for the new implementation.  Do you plan to add
the grub-mkconfig magic as well?  That will make this feature inmediately
available to end users.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


