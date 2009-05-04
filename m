Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M10ks-00067v-H0
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 12:10:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M10kq-00066e-E3
	for grub-devel@gnu.org; Mon, 04 May 2009 12:10:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M10kl-00064q-K1
	for grub-devel@gnu.org; Mon, 04 May 2009 12:10:55 -0400
Received: from [199.232.76.173] (port=55854 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M10kl-00064l-Es
	for grub-devel@gnu.org; Mon, 04 May 2009 12:10:51 -0400
Received: from mx20.gnu.org ([199.232.41.8]:43105)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M10kl-0001rm-4c
	for grub-devel@gnu.org; Mon, 04 May 2009 12:10:51 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1M10kk-0008LM-IH
	for grub-devel@gnu.org; Mon, 04 May 2009 12:10:50 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M10XI-0007wl-5L
	for grub-devel@gnu.org; Mon, 04 May 2009 17:56:56 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M10ki-0004Q8-Gl
	for grub-devel@gnu.org; Mon, 04 May 2009 18:10:48 +0200
Date: Mon, 4 May 2009 18:10:48 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20090504161048.GA16967@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Copyright lines not being updated!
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
X-List-Received-Date: Mon, 04 May 2009 16:10:56 -0000


Hi all,

Please remember to update copyright lines in files when you commit
copyright significant changes.  As a general rule of thumb, if your
commit modifies/adds more than 10 lines of code it's likely going to
be copyright-significant.  And if in doubt, it's better to err on the
safe side and update it anyway.

It becomes a PITA at the end of each year when the full list of modified
files needs to be checked manually.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


