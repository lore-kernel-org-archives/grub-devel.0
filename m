Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U3mNm-00081Y-F3
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2013 06:44:42 -0500
Received: from eggs.gnu.org ([208.118.235.92]:54222)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1U3mNd-0007q3-3q
	for grub-devel@gnu.org; Fri, 08 Feb 2013 06:44:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1U3mNa-00080i-Ad
	for grub-devel@gnu.org; Fri, 08 Feb 2013 06:44:33 -0500
Received: from dgate20.ts.fujitsu.com ([80.70.172.51]:22212)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1U3mNa-00080R-0B
	for grub-devel@gnu.org; Fri, 08 Feb 2013 06:44:30 -0500
DomainKey-Signature: s=s1536a; d=ts.fujitsu.com; c=nofws; q=dns;
	h=X-SBRSScore:X-IronPort-AV:Received:X-IronPort-AV:
	Received:Message-ID:Date:From:Organization:User-Agent:
	MIME-Version:To:Subject:References:In-Reply-To:
	X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=K1xgJBIvvQwKEr5K5U0I2k+jYSp6OEk/jCPhpQv8VCRLYVd4Bci3mfM0
	5amzoTguzc8TNe3rwUC09K9T9jwFUhZ5HAJJh/wMVr7EcyMRi5WyjJ5oA
	FH1IXCPaR2fSBkDBmdk7lIZTPbqecmJJuCBNcgX7C9m5JFew1eYObp9uc
	GHEv7veFvtUig3cocVHVOGe7RAVEyf+sWLxMmxN1R4sl7UNpo8kSCGRnm
	5YHjFtP+A7PHDqKEHPbPfnfhUmy3Y;
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=ts.fujitsu.com; i=@ts.fujitsu.com; q=dns/txt;
	s=s1536b; t=1360323870; x=1391859870;
	h=message-id:date:from:mime-version:to:subject:references:
	in-reply-to:content-transfer-encoding;
	bh=tkLeZYt3Cpu2xbhUJubDbcHpp3IiG6Bn2tVuJbGwjNY=;
	b=r6Q0MKX8Yu9aZnjBsYIgMcZjIIs1xZSGmfqeaTePM00OkBTTVcfQ04T/
	WGMhHl7OJK/Tv5D1bvkcIOZWJNoawMjNjUJFzFp5d/NVLxLC/OTnqkEx9
	xcyDOfd5oUjXkqx7lPQAlmNLWzXch3Bb3rgXP9iDDidzPM7pkIPxFFQv+
	thMabGK/i/6eGjA8ar10qqKn0c+fkH72as+DqsD/if3XwCq1e73FHDTmN
	cb5wb+9P6M1zA3gj/HVixXNblK/Zc;
X-SBRSScore: None
X-IronPort-AV: E=Sophos;i="4.84,629,1355094000"; d="scan'208";a="115500713"
Received: from unknown (HELO abgdate50u.abg.fsc.net) ([172.25.138.66])
	by dgate20u.abg.fsc.net with ESMTP; 08 Feb 2013 12:44:26 +0100
X-IronPort-AV: E=Sophos;i="4.84,629,1355094000"; 
   d="scan'208";a="473481"
Received: from unknown (HELO cooper.psw.pdbps.fsc.net) ([172.25.253.64])
	by abgdate50u.abg.fsc.net with ESMTP; 08 Feb 2013 12:44:26 +0100
Message-ID: <5114E519.1000501@ts.fujitsu.com>
Date: Fri, 08 Feb 2013 12:44:25 +0100
From: Martin Wilck <martin.wilck@ts.fujitsu.com>
Organization: Fujitsu Technology Solutions
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130110 Thunderbird/17.0.2
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB and the risk of block list corruption in extX
References: <51138645.4050405@ts.fujitsu.com>
In-Reply-To: <51138645.4050405@ts.fujitsu.com>
X-Enigmail-Version: 1.5.0
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 80.70.172.51
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 08 Feb 2013 11:44:36 -0000

> herefore I asked a similar question on ext4-devel.

The ext4 developers have made some interesting comments on the subject:
http://thread.gmane.org/gmane.comp.file-systems.ext4/36911On 02/07/2013

Regards
Martin

-- 
Dr. Martin Wilck
PRIMERGY System Software Engineer
x86 Server Engineering

FUJITSU
Fujitsu Technology Solutions GmbH
Heinz-Nixdorf-Ring 1
33106 Paderborn, Germany
Phone:			++49 5251 525 2796
Fax:			++49 5251 525 2820
Email:			martin.wilck@ts.fujitsu.com
Internet:		http://ts.fujitsu.com
Company Details:	http://ts.fujitsu.com/imprint

