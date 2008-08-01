Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOuwp-0002fV-KB
	for mharc-grub-devel@gnu.org; Fri, 01 Aug 2008 09:45:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOuwn-0002cu-OW
	for grub-devel@gnu.org; Fri, 01 Aug 2008 09:45:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOuwn-0002bg-5a
	for grub-devel@gnu.org; Fri, 01 Aug 2008 09:45:33 -0400
Received: from [199.232.76.173] (port=36227 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOuwm-0002bX-Up
	for grub-devel@gnu.org; Fri, 01 Aug 2008 09:45:33 -0400
Received: from aybabtu.com ([69.60.117.155]:38381)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KOuwl-0006ZJ-VU
	for grub-devel@gnu.org; Fri, 01 Aug 2008 09:45:32 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KOupt-00085s-Cl
	for grub-devel@gnu.org; Fri, 01 Aug 2008 15:38:25 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KOuvk-0003qM-6U
	for grub-devel@gnu.org; Fri, 01 Aug 2008 15:44:28 +0200
Date: Fri, 1 Aug 2008 15:44:28 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080801134428.GB14359@thorin>
References: <g6tj0h$aa7$2@ger.gmane.org>
	<ca0f59980807312123t1c1093b3t1a5839b8b533c925@mail.gmail.com>
	<4892907B.8020204@coresystems.de>
	<ca0f59980807312134m62633b2bqce0be310acd1d4de@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980807312134m62633b2bqce0be310acd1d4de@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: slight oddity in script parser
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
X-List-Received-Date: Fri, 01 Aug 2008 13:45:34 -0000

On Fri, Aug 01, 2008 at 12:34:20PM +0800, Bean wrote:
> 
> Hi,
> 
> In theory, it should be handled by the lexer. but actually, it's not
> so easy. lexer already has some issue, adding new handling would not
> help.

I'm not familiar with this part of GRUB.  But based on what you say, I think
before we venture into significant redesign of the parser we'd have to evaluate
what do we gain with it.

If it's just to support \ in comments, I think it's not worth the hassle to
implement and later debug any problems it creates.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


