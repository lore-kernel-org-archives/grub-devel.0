Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVxXZ-00027P-IQ
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 19:28:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVxXY-00026f-Ma
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:28:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVxXX-000256-6N
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:28:52 -0500
Received: from [199.232.76.173] (port=43514 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVxXW-00024t-Ul
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:28:51 -0500
Received: from aybabtu.com ([69.60.117.155]:44508)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LVxXW-0004i5-Hi
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:28:50 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LVxSJ-0001o7-Pw
	for grub-devel@gnu.org; Sun, 08 Feb 2009 01:23:28 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LVxX2-0004Su-Oh
	for grub-devel@gnu.org; Sun, 08 Feb 2009 01:28:20 +0100
Date: Sun, 8 Feb 2009 01:28:20 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090208002820.GA16969@thorin>
References: <20080704185723.GB32625@thorin>
	<1215204095.26019.142.camel@localhost>
	<20080705120757.GA1647@thorin>
	<1215282973.26019.183.camel@localhost>
	<20080719142707.GA23778@thorin>
	<bda1cfca0808110714p55b3065cicb8aefcd3cad635e@mail.gmail.com>
	<1233733265.3441.6.camel@fz.local>
	<1233752938.30696.4.camel@localhost>
	<1234035014.3506.3.camel@fz.local>
	<1234050869.15897.37.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1234050869.15897.37.camel@localhost>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Sun, 08 Feb 2009 00:28:52 -0000

On Sun, Feb 08, 2009 at 12:54:29AM +0100, Javier Martín wrote:
> Well, the only thing left to do is adding
> flex_bg - here goes the patch. It also clarifies a comment and corrects
> those added in my original patch and Robert's cleaned-up version that
> don't end with ".  */" as they should.

Committed, thanks.

> BTW: Robert, you're having a total mailing spree today! What's it been,
> 30 posts? Evolution nearly choked, and my spam filter was about to ban
> you as "mass mailing - possible spam" ;)

Yeah I guess I should check the list more often.  It's been a while...

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


