Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJuqG-0004NR-Ee
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 13:05:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJuqE-0004LH-I8
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:05:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJuqD-0004Ja-91
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:05:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJuqC-0004J6-Pi
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:05:48 -0500
Received: from el-out-1112.google.com ([209.85.162.176])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1JJuqC-0006Oj-9q
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:05:48 -0500
Received: by el-out-1112.google.com with SMTP id m34so472259ele.10
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 10:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=XK3IjbfOq91JfDHUaOiONLMDfUEDsU0w/qMs+X+zUSY=;
	b=cXAbyJmZTjw0J9s8AxrSPxs+rRhUQvgG3rrSeMt4HYSI8Nv/aI8g9+Dtpbfm17mOaHxt1HJl131F4l8j+dGSbVRgZ3gEnPS1FPHB3SCv9v9xSr+WEWn5VrXrEjtEMckXh32vPq7pLDcUa6Gn2ChJerAKjWlP4jwLhm/nlZBrq+c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=UTygVIZTPPVETF4ak5AZAgrnrXG9deRTrSwKnpKDXjqiKVEzBnYHlvejFWNirbWqtHcMPKgla04R9v3DfMo6ZxtEMYTB0kpJBieHAeoN4nd5oUjlORK7tORz//7GwHNrq53btgrzHgORp7I1bUbDI7OTPeuY15GtHPVF7sQEwB0=
Received: by 10.142.242.8 with SMTP id p8mr3499812wfh.166.1201629946627;
	Tue, 29 Jan 2008 10:05:46 -0800 (PST)
Received: by 10.142.212.4 with HTTP; Tue, 29 Jan 2008 10:05:46 -0800 (PST)
Message-ID: <511f47f50801291005l782e6b8flb23083afa51b050e@mail.gmail.com>
Date: Tue, 29 Jan 2008 23:35:46 +0530
From: shirish <shirishag75@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: No entries seen in grub 2 menu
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
X-List-Received-Date: Tue, 29 Jan 2008 18:05:50 -0000

Hi all,
   First of all Robert, thanx for answering.  I know grub2 uses
grub2.cfg & not menu.lst but was thinking if there is some way
whatever is in grub.cfg can be passed to menu.lst so in some way I can
see the menu without changing the entries manually, but now it seems
there is no way to do it unless I just am on grub 0.97
   Now there is another thing which has been the same for the last 6
months. There is no menu entries in grub2. I get the rectangular box &
that's it. Just for reference here are the same 2 links :-

http://pastebin.ca/877007 menu.lst (which is of grub 0.97 or grub legacy)

http://pastebin.ca/877010 grub.cfg ( the newer grub uses this)

Now from what little I understand when I click on the first option it
chainloads to grub2 & tries to read grub.cfg . Now something or the
other doesn't get it right for I'm not able to see any of the entries.
I don't know whether it has anything to do with unifont.pff or
something else?

I know unifont has been having some problems. I reported one such
thing about 6-7 months which hasn't moved anywhere till now.
https://bugs.launchpad.net/ubuntu/+source/unifont/+bug/122565 .
Subsequently I see this mail
http://www.mail-archive.com/debian-qa-packages@lists.debian.org/msg19430.html
& it isn't encouraging. If unifont has some issues how can we use
other fonts? What is the *.pff extension?  This again may be a repost
hence apologies if they are.
-- 
          Regards,
          Shirish Agarwal
  This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/

065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17


