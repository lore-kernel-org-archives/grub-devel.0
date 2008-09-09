Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kd2VW-0004zw-Q4
	for mharc-grub-devel@gnu.org; Tue, 09 Sep 2008 08:39:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kd2VU-0004xi-Oy
	for grub-devel@gnu.org; Tue, 09 Sep 2008 08:39:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kd2VQ-0004wF-Jf
	for grub-devel@gnu.org; Tue, 09 Sep 2008 08:39:43 -0400
Received: from [199.232.76.173] (port=42782 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kd2VQ-0004w5-Cy
	for grub-devel@gnu.org; Tue, 09 Sep 2008 08:39:40 -0400
Received: from aybabtu.com ([69.60.117.155]:50127)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Kd2VP-0001gs-VL
	for grub-devel@gnu.org; Tue, 09 Sep 2008 08:39:40 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1Kd2KS-0004YR-Dz
	for grub-devel@gnu.org; Tue, 09 Sep 2008 14:28:20 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Kd2Tn-0000qD-LK
	for grub-devel@gnu.org; Tue, 09 Sep 2008 14:37:59 +0200
Date: Tue, 9 Sep 2008 14:37:59 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080909123759.GA3079@thorin>
References: <48BED2B2.1060000@gmail.com> <20080904194015.GF9133@thorin>
	<48C05923.3060001@gmail.com> <20080908133815.GA21754@thorin>
	<48C56E79.9080502@gmail.com> <20080908183119.GC31031@thorin>
	<48C5C78F.8010502@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <48C5C78F.8010502@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Re: Multiple partition maps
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
X-List-Received-Date: Tue, 09 Sep 2008 12:39:45 -0000

On Tue, Sep 09, 2008 at 02:47:11AM +0200, phcoder wrote:
> Robert Millan wrote:
> > On Mon, Sep 08, 2008 at 08:27:05PM +0200, phcoder wrote:
> >> Robert Millan wrote:
> >>> On Thu, Sep 04, 2008 at 11:54:43PM +0200, phcoder wrote:
> >>>> BTW GPT module checks the protective MBR. In some cases when legay OS
> >>>> modified the MBR it's no longer "protective MBR". And in theese cases
> >>>> GRUB will refuse to boot. Isn't the magic number check enough?
> >>> If there's at least one protective GPT partition (0xee), I think this should
> >>> be considered enough to accept the partmap as GPT.
> >>>
> >> In GPT module if first partition is not of type 0xee then it's
> >> considered that no GPT is present. Is think that this check is
> >> error-prone (with e.g. bootcamp) and unnecessary
> > 
> > Agreed.  Can you fix this?
> > 
> 
> I send a patch for it. However I couldn't test it because of the bug in
> the make system. About the bug I'll post in appropriate thread. In that
> patch the pc module explicitely checks for the absence of GPT table. IMO
> it's ugly. Another alternative would be to assign priorities to the
> partition tables. I also tried this way and send patch for it. Again I
> couldn't test it.

This patch looks overly complicated.  Fixing the discussed problem ought
to be much simpler...

> -  /* Make sure the MBR is a protective MBR and not a normal MBR.  */
> -  if (mbr.entries[0].type != GRUB_PC_PARTITION_TYPE_GPT_DISK)
> -    return grub_error (GRUB_ERR_BAD_PART_TABLE, "no GPT partition map found");

... here, it'd be just a matter of replacing this hardcoded '0' with an
iterator.

And maybe something similar for partmap/pc.c.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


