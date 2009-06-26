Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MKEu1-0001uG-0O
	for mharc-grub-devel@gnu.org; Fri, 26 Jun 2009 13:07:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MKEtz-0001pc-1I
	for grub-devel@gnu.org; Fri, 26 Jun 2009 13:07:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MKEtt-0001cR-VS
	for grub-devel@gnu.org; Fri, 26 Jun 2009 13:07:50 -0400
Received: from [199.232.76.173] (port=47504 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MKEtt-0001c2-Ms
	for grub-devel@gnu.org; Fri, 26 Jun 2009 13:07:45 -0400
Received: from aybabtu.com ([69.60.117.155]:60341)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MKEtt-0006va-7S
	for grub-devel@gnu.org; Fri, 26 Jun 2009 13:07:45 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MKDqW-0004sX-8m
	for grub-devel@gnu.org; Fri, 26 Jun 2009 18:00:12 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MKEtq-0005xm-K6
	for grub-devel@gnu.org; Fri, 26 Jun 2009 19:07:42 +0200
Date: Fri, 26 Jun 2009 19:07:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090626170742.GB22854@thorin>
References: <qsd645hi3l2nip10sjufr3210adoqqf050@4ax.com>
	<1245947001.16538.12.camel@mj>
	<s1k8451lsa7a1u813odklotv5iqv850nq0@4ax.com>
	<1246030949.1036.14.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1246030949.1036.14.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Is it possible to install grub4dos on utfs partiton?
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
X-List-Received-Date: Fri, 26 Jun 2009 17:07:51 -0000

On Fri, Jun 26, 2009 at 11:42:29AM -0400, Pavel Roskin wrote:
> On Fri, 2009-06-26 at 12:38 +0800, Hongyi Zhao wrote:
> 
> > FYI, could someone please give me some hints on the maillist/newsgroup
> > aimed for grub4dos?

GRUB 2 works well at chainloading from NTLDR, it's just not documented.

Perhaps someone would be interested in writing a wiki page?  One can
easily figure it out by checking the source code for win32-loader
(see http://goodbye-microsoft.com/).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


