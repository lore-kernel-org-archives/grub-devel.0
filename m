Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOPW6-0000T3-AE
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2006 20:30:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOPW4-0000Sx-IP
	for grub-devel@gnu.org; Tue, 28 Mar 2006 20:30:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOPW1-0000Sk-Pm
	for grub-devel@gnu.org; Tue, 28 Mar 2006 20:30:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOPW1-0000Sh-KW
	for grub-devel@gnu.org; Tue, 28 Mar 2006 20:30:29 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOPXr-00073u-VF
	for grub-devel@gnu.org; Tue, 28 Mar 2006 20:32:24 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id A849D3C00627C
	for <grub-devel@gnu.org>; Wed, 29 Mar 2006 04:37:22 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 6CA0E3C004AD1
	for <grub-devel@gnu.org>; Wed, 29 Mar 2006 04:37:21 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 29 Mar 2006 02:30:23 +0100
User-Agent: KMail/1.8.2
References: <87r74mucyr.fsf@hardknott.home.whinlatter.ukfsn.org>
In-Reply-To: <87r74mucyr.fsf@hardknott.home.whinlatter.ukfsn.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200603290330.24093.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.494227, version=0.17.2
Subject: Re: [patch] Install modules into correct location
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
X-List-Received-Date: Wed, 29 Mar 2006 01:30:33 -0000

On Tuesday 28 March 2006 11:37, Roger Leigh wrote:
> The modules are currently installed into "pkgdatadir".  This is wrong,
> because datadir is for "read-only architecture-independent data", and
> the modules are object code, which belongs in libdir.

Thank you for your report. You are right. Your patch should be applied.

Okuji


