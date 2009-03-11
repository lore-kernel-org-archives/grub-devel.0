Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhVcs-0002W8-Aj
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2009 17:06:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhVcq-0002W1-W4
	for grub-devel@gnu.org; Wed, 11 Mar 2009 17:06:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhVcp-0002Vk-Gq
	for grub-devel@gnu.org; Wed, 11 Mar 2009 17:06:04 -0400
Received: from [199.232.76.173] (port=54986 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhVcp-0002Vd-Eh
	for grub-devel@gnu.org; Wed, 11 Mar 2009 17:06:03 -0400
Received: from aybabtu.com ([69.60.117.155]:40821)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LhVcn-0000NO-SD
	for grub-devel@gnu.org; Wed, 11 Mar 2009 17:06:02 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LhVUU-0008A5-1C
	for grub-devel@gnu.org; Wed, 11 Mar 2009 21:57:26 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LhVcc-0007nr-5R
	for grub-devel@gnu.org; Wed, 11 Mar 2009 22:05:50 +0100
Date: Wed, 11 Mar 2009 22:05:50 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090311210550.GA29956@thorin>
References: <1236620234.16943.20.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1236620234.16943.20.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Use hfs case ordering - another try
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
X-List-Received-Date: Wed, 11 Mar 2009 21:06:05 -0000

On Mon, Mar 09, 2009 at 01:37:14PM -0400, Pavel Roskin wrote:
> Hello!
> 
> It's a shame the discussion about hfs got nowhere.  I've made another
> patch.  I didn't look at the Linux hfs sources or at any previous
> patches.  I took the case ordering table from hfsutils 3.2.6, which is
> licensed under GPL v2 or newer.  Then I ran the table through a simple
> program to make it more readable (attached for reference).  The values
> in the table have been normalized to avoid gaps.  Values for equal
> characters are initialized on the same line for readability.
> 
> ChangeLog:
> 
> 	* fs/hfs.c (grub_hfs_strncasecmp): New function.
> 	(grub_hfs_cmp_catkeys): Use HFS specific string comparison.

Seems good to me.  Thanks Pavel.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


