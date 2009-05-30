Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAPoL-0002Ts-5d
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 10:45:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAPoJ-0002Sq-A7
	for grub-devel@gnu.org; Sat, 30 May 2009 10:45:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAPoE-0002MC-5i
	for grub-devel@gnu.org; Sat, 30 May 2009 10:45:22 -0400
Received: from [199.232.76.173] (port=32919 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAPoD-0002M0-VR
	for grub-devel@gnu.org; Sat, 30 May 2009 10:45:18 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:63187)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAPoD-00071R-JI
	for grub-devel@gnu.org; Sat, 30 May 2009 10:45:17 -0400
Received: by bwz5 with SMTP id 5so7305393bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 07:45:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=9c3/NrHm0qGKe1IWC5FWWfk1tQrtFGowksL8SpiFRA0=;
	b=kV68xPKsfwVhL7b5lbW/Xla4bi7Sc/z1IjN9uO76vFgjYPELDi13vS4TsRfXH2AwDI
	kON5lerkA84vsAlQdD/zZ/NLcKzZfGdj9HgjANkfWJqb2Z7SHUkYnJRmdm8zdXBmpwY7
	OyAgp6Lb38NeggBvrSvKfOvnpj4nP+lU5ZleI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=SV8z1SMJ3LiVGybZR2rY70yH6tH9WWMpyMuSom/DWGBoV0b00d83gYM1npBbB2lRWz
	k0oDBIPbon8DQ93h42fTpsJWNyqk2ACVBZwjDRQzdjoOlYGkKRNDK7lPBn/W7+ufBiAt
	zJK99V9u/aVO0+0q+ZqZs7zKeUUTOcpKRZw1I=
MIME-Version: 1.0
Received: by 10.204.59.14 with SMTP id j14mr3619998bkh.39.1243694716440; Sat, 
	30 May 2009 07:45:16 -0700 (PDT)
Date: Sat, 30 May 2009 16:45:16 +0200
Message-ID: <d7ead6de0905300745t33af2468y3e5bb2f1f6028d9f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 5/18] Check if cc is from apple toolchain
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
X-List-Received-Date: Sat, 30 May 2009 14:45:24 -0000

This patch checks if cc is Apple's version and enables additional
command line arguments if it is

-- 
Regards
Vladimir 'phcoder' Serbinenko


