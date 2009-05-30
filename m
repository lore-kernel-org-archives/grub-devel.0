Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAPvT-0007fk-21
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 10:52:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAPvR-0007fS-RH
	for grub-devel@gnu.org; Sat, 30 May 2009 10:52:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAPvN-0007YP-CA
	for grub-devel@gnu.org; Sat, 30 May 2009 10:52:45 -0400
Received: from [199.232.76.173] (port=38919 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAPvN-0007YB-7z
	for grub-devel@gnu.org; Sat, 30 May 2009 10:52:41 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:63339)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAPvM-0008GN-CT
	for grub-devel@gnu.org; Sat, 30 May 2009 10:52:40 -0400
Received: by fxm17 with SMTP id 17so7412758fxm.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 07:52:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=EYX7y/lve6vHJkvYL89KzO88mwXazzBwXAUW4D3dw6U=;
	b=IwLW0LifYUerTTtp/KVwcXmos3svNiGgb0YHdq/XrvqatsBMJgX8Gm0czJTEyPDWmC
	4o1c/3kLyQ8NSXs1xzP47rVc1NsjvDhnOKWeCwhAxQYG+00FWpnVYePd9+rojXnyYzqd
	p05+WG96Qkt7YoshYShv5W4ppaxOpWY8Viewo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=f+6NdQnbP1Fn/O6yQ566Yb6zZviagRrS1YQOGT+cjA2CcZvfgxjjpX6R9lVJmUbYWx
	M2eEjLebJM4yNqLXKjc6A9rFRQX5Hj9jNmdAvrjKfWF6JwQHueAgxuPLzLmDqZdLDpDO
	fo3gsFIfslNaz6kq+cuIdTm5qckMGLMNcnoZM=
MIME-Version: 1.0
Received: by 10.204.52.2 with SMTP id f2mr3628257bkg.90.1243695159043; Sat, 30 
	May 2009 07:52:39 -0700 (PDT)
Date: Sat, 30 May 2009 16:52:39 +0200
Message-ID: <d7ead6de0905300752r5818fd6eoc25a2b019bbb09d3@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 9/18] support small mcmodel when compiling 64-bit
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
X-List-Received-Date: Sat, 30 May 2009 14:52:46 -0000

This patch allows 64-bit grub2 to be compiled on older cc/gcc although
with limitation that it can't access memory beyond 4-GiB

-- 
Regards
Vladimir 'phcoder' Serbinenko


