Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfI1u-000700-7J
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 14:43:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfI1r-0006x1-0c
	for grub-devel@gnu.org; Sun, 23 Aug 2009 14:42:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfI1q-0006ve-1h
	for grub-devel@gnu.org; Sun, 23 Aug 2009 14:42:58 -0400
Received: from [199.232.76.173] (port=43969 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfI1p-0006vS-PL
	for grub-devel@gnu.org; Sun, 23 Aug 2009 14:42:57 -0400
Received: from ey-out-1920.google.com ([74.125.78.145]:6030)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfI1p-0003i7-BT
	for grub-devel@gnu.org; Sun, 23 Aug 2009 14:42:57 -0400
Received: by ey-out-1920.google.com with SMTP id 5so547174eyb.24
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 11:42:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=GXeWc9dLTkueNlsIjZ+Koo9bmOoxNytCF3XVN7JNzeo=;
	b=Mziq73eSC6O3AAnQ2GhShP0YGT9Hvazsixv/3efX/pa6roVnoDfwoqKD4zbgF3IpG0
	aukU7z6986uQIHhM2kBk2fE/SeOuXlroBZCjyQDO7BeCL69wZMw32OaHOMKOgx93wLSv
	r2qkPvhl5fRG0KqRoWTipYEqK4O5/MGN8fHG8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ecW1EPHeQLaGAyP35+dUBNRKQx3Nys6IJ27W0f3iaE8AV19nrd0qXNTdDjXeDMxV+i
	jFnfEWd1CAF74xNnYF186PC/mQYbCY2//9dFNJMgDVWjJ6kR+KnTx4bbz20c4VZArkm5
	g0PU6o0YlcB7EQqTMkQpGtos/6Io+BdxzA+tA=
MIME-Version: 1.0
Received: by 10.210.17.16 with SMTP id 16mr3939818ebq.17.1251052972879; Sun, 
	23 Aug 2009 11:42:52 -0700 (PDT)
In-Reply-To: <20090823120116.GP4130@thorin>
References: <20090818175751.GA8971@thorin> <20090823120116.GP4130@thorin>
Date: Sun, 23 Aug 2009 20:42:52 +0200
Message-ID: <d7ead6de0908231142w639890bei3bb3cff70bc9b612@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: pc.mod -> part_msdos.mod (etc)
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
X-List-Received-Date: Sun, 23 Aug 2009 18:42:59 -0000

>> As was discussed in http://www.mail-archive.com/grub-devel@gnu.org/msg06210.html
>> I intend to prefix all partmap modules with "part_" and rename "pc" to
>> "part_msdos".
This partition scheme is "PC-style" ans calling it "msdos" effectively
means miscrediting IBM's work to Microsoft. I don't believe this to be
correct.

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


