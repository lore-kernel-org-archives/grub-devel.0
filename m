Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVuFw-0005HJ-5E
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 15:58:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVuFt-0005Ew-RQ
	for grub-devel@gnu.org; Sat, 07 Feb 2009 15:58:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVuFs-0005CT-3y
	for grub-devel@gnu.org; Sat, 07 Feb 2009 15:58:24 -0500
Received: from [199.232.76.173] (port=37819 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVuFs-0005CI-0y
	for grub-devel@gnu.org; Sat, 07 Feb 2009 15:58:24 -0500
Received: from aybabtu.com ([69.60.117.155]:49919)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LVuFr-0007IJ-I6
	for grub-devel@gnu.org; Sat, 07 Feb 2009 15:58:23 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LVuAf-00061i-Mu
	for grub-devel@gnu.org; Sat, 07 Feb 2009 21:53:02 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LVuFN-0001UE-VD
	for grub-devel@gnu.org; Sat, 07 Feb 2009 21:57:53 +0100
Date: Sat, 7 Feb 2009 21:57:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090207205753.GK988@thorin>
References: <1DBD6EAA-F8CB-40DA-A887-3DCACDB1F731@mandriva.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1DBD6EAA-F8CB-40DA-A887-3DCACDB1F731@mandriva.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] fix case insensitiveness support for hfs+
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
X-List-Received-Date: Sat, 07 Feb 2009 20:58:26 -0000

On Mon, Jan 12, 2009 at 10:18:58PM +0100, Michael Scherer wrote:
> Hi,
> 
> while testing grub2-svn on a macbook, I have just seen that grub2 do  
> not treat
> HFS+ as case insensitive ( and so it could not load the config file  
> with my laptop,
> because of a case problem ).
> 
> According to http://developer.apple.com/technotes/tn/tn1150.html :
> "HFS Plus stores strings fully decomposed and in canonical order. HFS  
> Plus compares strings
> in a case-insensitive fashion. Strings may contain Unicode characters  
> that must be ignored
> by this comparison. For more details on these subtleties, see Unicode  
> Subtleties."
> 
> I also have a second patch for the same problem on hfsx , send in a  
> second mail.

Hi,

Next time, please end comments with ".  */" and refer to function in
ChangeLog.  I fixed these for you.

Committed, thanks!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


