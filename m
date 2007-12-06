Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J0FwS-0006Gh-OQ
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2007 07:35:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J0FwR-0006E5-DU
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:34:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J0FwQ-0006CJ-Lq
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:34:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J0FwQ-0006By-6o
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:34:58 -0500
Received: from mailout08.sul.t-online.de ([194.25.134.20]
	helo=mailout08.sul.t-online.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1J0FwP-0001XE-U5
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:34:58 -0500
Received: from fwd33.aul.t-online.de by mailout08.sul.t-online.com with smtp 
	id 1J0FwO-0002hQ-00; Thu, 06 Dec 2007 13:34:56 +0100
Received: from localhost
	(T5z4HOZErhSHzelEKV6dgFT5NgZiGxT98SEv5E739BHT1BgUgimeiivUXMEX+gOQ3I@[172.20.101.250])
	by fwd33.aul.t-online.de
	with esmtp id 1J0Fw2-0gtLyy0; Thu, 6 Dec 2007 13:34:34 +0100
MIME-Version: 1.0
In-Reply-To: <20071206120418.GD13758@thorin>
References: <4743378E.4070204@t-online.de> <20071206120418.GD13758@thorin>
Date: Thu, 06 Dec 2007 13:34:34 +0100
Errors-To: "Christian Franke" <Christian.Franke@t-online.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-1-3
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1J0Fw2-0gtLyy0@fwd33.aul.t-online.de>
X-ID: T5z4HOZErhSHzelEKV6dgFT5NgZiGxT98SEv5E739BHT1BgUgimeiivUXMEX+gOQ3I@t-dialin.net
X-TOI-MSGID: 5a89a10b-76d8-4475-b0bf-5a7c18b58437
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Add grub-mkrescue --exclude  option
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
X-List-Received-Date: Thu, 06 Dec 2007 12:34:59 -0000

Robert Millan wrote:
> On Tue, Nov 20, 2007 at 08:37:50PM +0100, Christian Franke wrote:
> > This adds an option to exclude specific modules from the rescue
> > image.
> > 
> 
> Do you want this because of the ata module ?  Inclussion of ata.mod at
> this point is IMO a bug.  If that's your only reason for wanting this
> feature, I'd rather exclude ata.mod instead (but in that case, we'd
> have to figure out how to allow user to include it in case she _wants_
> to).

The necessary exclusion of the ata.mod was actually the reason to
provide this patch. But it also may be useful to track down module
related problems in the future. It is more convenient to use if you want
to exclude a few modules for some reason.

Christian





