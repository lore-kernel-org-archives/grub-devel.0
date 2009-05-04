Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M10xc-0003XD-73
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 12:24:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M10xa-0003Ui-Nt
	for grub-devel@gnu.org; Mon, 04 May 2009 12:24:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M10xW-0003M7-Q8
	for grub-devel@gnu.org; Mon, 04 May 2009 12:24:06 -0400
Received: from [199.232.76.173] (port=59142 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M10xW-0003Lt-KR
	for grub-devel@gnu.org; Mon, 04 May 2009 12:24:02 -0400
Received: from aybabtu.com ([69.60.117.155]:37296)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M10xW-00044t-BI
	for grub-devel@gnu.org; Mon, 04 May 2009 12:24:02 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M10k2-0008Pu-UE
	for grub-devel@gnu.org; Mon, 04 May 2009 18:10:07 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M10xT-0004Vb-25
	for grub-devel@gnu.org; Mon, 04 May 2009 18:23:59 +0200
Date: Mon, 4 May 2009 18:23:59 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090504162359.GA17324@thorin>
References: <20090502111547.GA28211@thorin> <1241325308.8745.39.camel@ct>
	<20090503165547.GC22078@thorin> <1241370273.4472.30.camel@ct>
	<20090503205429.GA8753@thorin> <1241384553.2442.135.camel@ct>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1241384553.2442.135.camel@ct>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] improve error messages in grub-setup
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
X-List-Received-Date: Mon, 04 May 2009 16:24:07 -0000

On Sun, May 03, 2009 at 05:02:33PM -0400, Pavel Roskin wrote:
> > > grub_util_warn() doesn't set any flag that there have been
> > > warnings.
> > 
> > That's an option, too.  But it would preclude the possibility of issuing
> > warnings for which we don't want to require --force (i.e. lesser evils).
> > I wonder if that would be a problem?
> 
> We can decide it when we know what the lesser evils are.  I'm fine with
> your patch.

Alright then, I checked it in.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


