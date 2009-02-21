Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LasQu-0001b3-1o
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 09:02:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LasQo-0001Zp-Ua
	for grub-devel@gnu.org; Sat, 21 Feb 2009 09:02:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LasQn-0001Z8-0a
	for grub-devel@gnu.org; Sat, 21 Feb 2009 09:02:14 -0500
Received: from [199.232.76.173] (port=56978 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LasQl-0001Yt-Pv
	for grub-devel@gnu.org; Sat, 21 Feb 2009 09:02:12 -0500
Received: from aybabtu.com ([69.60.117.155]:50366)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LasQl-0001rR-8V
	for grub-devel@gnu.org; Sat, 21 Feb 2009 09:02:11 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LasKF-00075x-Bg
	for grub-devel@gnu.org; Sat, 21 Feb 2009 14:55:27 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LasQi-0004IN-SG
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:02:08 +0100
Date: Sat, 21 Feb 2009 15:02:08 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090221140208.GN16068@thorin>
References: <499F04F2.7040302@earthlink.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <499F04F2.7040302@earthlink.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Writing to superblock?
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
X-List-Received-Date: Sat, 21 Feb 2009 14:02:16 -0000

On Fri, Feb 20, 2009 at 02:30:58PM -0500, BandiPat wrote:
>
> Anyway, the writer of the script ask me a question I have not been able  
> to find anything about, so I thought I would come straight to you guys!  
> I already know that Grub2 will work with XFS and will write to the MBR, 
> but he is asking about Superblocks also when using XFS.  Will it? Any 
> special instructions needed to do that?  I hope I am asking the right 
> question.  Just let me know if you need more clarification.

This is highly discouraged and won't work at all in some cases (I think XFS
is one of those).  Just install to MBR instead.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


