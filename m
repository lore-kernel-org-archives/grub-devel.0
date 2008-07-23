Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLSJu-0001NV-9Q
	for mharc-grub-devel@gnu.org; Tue, 22 Jul 2008 20:35:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLSJs-0001NO-Cc
	for grub-devel@gnu.org; Tue, 22 Jul 2008 20:35:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLSJo-0001Mx-QL
	for grub-devel@gnu.org; Tue, 22 Jul 2008 20:35:03 -0400
Received: from [199.232.76.173] (port=40861 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLSJo-0001Mu-L6
	for grub-devel@gnu.org; Tue, 22 Jul 2008 20:35:00 -0400
Received: from aybabtu.com ([69.60.117.155]:48911)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KLSJo-0008EW-97
	for grub-devel@gnu.org; Tue, 22 Jul 2008 20:35:00 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KLSDu-0003c6-5m
	for grub-devel@gnu.org; Wed, 23 Jul 2008 02:28:54 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KLSIs-0006w0-2t
	for grub-devel@gnu.org; Wed, 23 Jul 2008 02:34:02 +0200
Date: Wed, 23 Jul 2008 02:34:01 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080723003401.GA26581@thorin>
References: <20080704135501.GA2612@thorin> <20080722222311.GA16860@thorin>
	<1216766948.5601.36.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1216766948.5601.36.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] avoid expensive load of all fonts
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
X-List-Received-Date: Wed, 23 Jul 2008 00:35:04 -0000

On Tue, Jul 22, 2008 at 06:49:08PM -0400, Pavel Roskin wrote:
> On Wed, 2008-07-23 at 00:23 +0200, Robert Millan wrote:
> > > -	ruby $(srcdir)/util/unifont2pff.rb 0-127 $(UNIFONT_HEX) > $@
> > > +	ruby $(srcdir)/util/unifont2pff.rb 0x0-0x7f $(UNICODE_ARROWS) $(UNICODE_LINES) $(UNIFONT_HEX) > $@
> 
> We should be able to use 0x20-0x7f.  I checked it and it seems to be OK.

Fine with me.  A few milliseconds less :-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


