Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZPqi-0001NF-Jg
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 08:46:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZPqh-0001MH-13
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:46:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZPqf-0001Kw-Bh
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:46:38 -0400
Received: from [199.232.76.173] (port=41297 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZPqf-0001Kd-0p
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:46:37 -0400
Received: from aybabtu.com ([69.60.117.155]:44782)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KZPqe-0001v2-MT
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:46:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KZPgo-000712-EG; Sat, 30 Aug 2008 14:36:26 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KZPpG-0001jR-P5; Sat, 30 Aug 2008 14:45:10 +0200
Date: Sat, 30 Aug 2008 14:45:10 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080830124510.GK16775@thorin>
References: <87d4jsgfpz.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87d4jsgfpz.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: "Yoshinori K. Okuji" <okuji@enbug.org>
Subject: Re: Handlers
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
X-List-Received-Date: Sat, 30 Aug 2008 12:46:39 -0000

On Fri, Aug 29, 2008 at 02:36:56PM +0200, Marco Gerards wrote:
> Hi,
> 
> This patch adds handler support to GRUB 2.  This makes it easier to
> add new handlers to GRUB without duplicating code over and over.  Bean
> wanted this for some of his ideas :-)
> 
> Okuji (and others), can you please review this patch?  It is an
> intrusive (but yet small!) change of which I hope most people agree
> with.  I just don't want to commit this without proper review.

Does it reduce code size (or at least, have the potential to do so)?  Would
be nice if it did.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


