Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cy5BT-0003ja-K3
	for mharc-grub-devel@gnu.org; Tue, 11 Apr 2017 19:26:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leslie.satenstein@gmail.com>) id 1cy3hj-0005aW-UR
	for grub-devel@gnu.org; Tue, 11 Apr 2017 17:52:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leslie.satenstein@gmail.com>) id 1cy3hg-0001td-4K
	for grub-devel@gnu.org; Tue, 11 Apr 2017 17:52:04 -0400
Received: from mail-io0-x234.google.com ([2607:f8b0:4001:c06::234]:34210)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leslie.satenstein@gmail.com>)
	id 1cy3hf-0001tL-Vl
	for grub-devel@gnu.org; Tue, 11 Apr 2017 17:52:00 -0400
Received: by mail-io0-x234.google.com with SMTP id a103so20097652ioj.1
	for <grub-devel@gnu.org>; Tue, 11 Apr 2017 14:51:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=message-id:subject:from:to:date:mime-version
	:content-transfer-encoding;
	bh=TntKPBeGDRVIiaiVHAEU8WZbKRmv8HKVgB4SmbzWEOA=;
	b=vQyx7e1kvuTc+JJWvxaeMHcLUin6mK2NaCtYsDtvtF5OsRlNCCUiN9v6RY13ILwA2w
	vn1noOE+/D3fycaO2fNdIfXVEg9+sBnU9rvSnwwWwZoyK+Pe6WTGv1+Eekkc45PDiMep
	xb+r/d52E3a0SsOVSbqksru0w88AimMKz+LicmZ+cpqtSTaZNxKT6AmO8s8T3mbRHwGd
	nu1LOSd2F7DV15RFJnKaXq/tUjm5269s1SLz3rFRVtgWtrFtSmcsSh0unVvTkZElgfuL
	kKXMdQzwJKa12Hrn1/zqbtmWF6ZDFF0/hJTgqKZOpJ+BRczqq7lLtz7gSJ+BgvQUP37y
	/wqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:message-id:subject:from:to:date:mime-version
	:content-transfer-encoding;
	bh=TntKPBeGDRVIiaiVHAEU8WZbKRmv8HKVgB4SmbzWEOA=;
	b=uLp6KFcL5Skrph5nC4n4tBAlW02i0Y6b9w4mU4giDCr4xhcZ+8KTwVCIyGd7H10zBx
	vETm25Li8+hfkzkOZZKQWW3jvmsVteqy6+U1QJ1kD+Gz3ycVcVPS02Yl81crVX7WNudg
	WN4aD7+PMq/YrqQjWdbcU8dJQ7jZ0Nkb2J9tZOqafHoGeF69k+/UMBW4x1DT67j/uWOY
	B+BiAFAXZvKkuJ9eSbYJRjYWdoXkMJPKh+gS2nBSpJS8BSmx9HDdY0zJgKc8qN+vUh7x
	hbH0RjVJceDTnJRvjzRDZD0hffPv3kRV8xhuRrTN9G1Hr9q5zKk8iBx74oFqhXH9FzKB
	cHMQ==
X-Gm-Message-State: AN3rC/4m+BHHhMfnOglpBKxRloqTt/lCvgqJ/moA+KmKjvrOlfgTKFV2b2IWCI/plYEbkw==
X-Received: by 10.107.135.163 with SMTP id r35mr22749658ioi.36.1491947517637; 
	Tue, 11 Apr 2017 14:51:57 -0700 (PDT)
Received: from RFRemix (mtrlpq4706w-lp140-01-174-89-81-240.dsl.bell.ca.
	[174.89.81.240]) by smtp.googlemail.com with ESMTPSA id
	f63sm1485672ita.26.2017.04.11.14.51.56 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 11 Apr 2017 14:51:57 -0700 (PDT)
Message-ID: <1491947516.31748.4.camel@gmail.com>
Subject: Grub2, can the following be done
From: Leslie Satenstein <leslie.satenstein@gmail.com>
To: grub-devel@gnu.org
Date: Tue, 11 Apr 2017 17:51:56 -0400
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.22.6 (3.22.6-2.fc25) 
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::234
X-Mailman-Approved-At: Tue, 11 Apr 2017 19:26:49 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 11 Apr 2017 21:52:05 -0000

Current-Setup
=============
SYSTEM-A Grub2 >-----+ Points to A,B,C,D,E 
                     +-->SYSTEM-B Grub2 Points to B,A,C,D,E
                     +-->SYSTEM-C Grub2 Points to C,A,B,D,E
                     +-->SYSTEM-D Grub2 Points to D,A,B,C,E
                     +-->SYSTEM-E Grub2 Points to E,A,B,C,D
                     
Problem
=======
any update to A,B.C.D.E needs a recreation of grub.cfg for each (all)
the others


Is it possible to do the following?

SYSTEM-A Grub2 >-----+A,[MASTER=Grub2]     
                     +-->SYSTEM-B Grub2 Points to B,[MASTER=Grub2]
                     +-->SYSTEM-C Grub2 Points to C,[MASTER=Grub2]
                     +-->SYSTEM-D Grub2 Points to D,[MASTER=Grub2]
                     +-->SYSTEM-E Grub2 Points to E,[MASTER=Grub2]

[Master-Grub2]
     Copy of all Grub.cfgs, neatly organized?

Any update of any system must also update MASTER-GRUB2



