Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UrJRk-0005BH-59
	for mharc-grub-devel@gnu.org; Mon, 24 Jun 2013 22:57:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54490)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UrJRh-0005Aq-6w
	for grub-devel@gnu.org; Mon, 24 Jun 2013 22:57:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UrJRg-000427-El
	for grub-devel@gnu.org; Mon, 24 Jun 2013 22:57:29 -0400
Received: from mail-ee0-x22f.google.com ([2a00:1450:4013:c00::22f]:61119)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UrJRg-00041t-7I
	for grub-devel@gnu.org; Mon, 24 Jun 2013 22:57:28 -0400
Received: by mail-ee0-f47.google.com with SMTP id e49so6377518eek.34
	for <grub-devel@gnu.org>; Mon, 24 Jun 2013 19:57:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=s07/1Dt1xv3Eu4RPStWmizEWKyXZdxF/fgX7Cb72+dA=;
	b=JzQo45+ZW2RUCKV3FKcezjkrC/8eKTtKT0oCoNfx1o90aCMGYfdhLG5iV5a0+YVhpw
	WDBcUtCV97EcLJM7wrPkYk/UZO7C3jCsU0PhRFDNm28FRkyTS42Rlu70MPiWXpmXR594
	7axVdPRxo8XA0aN6i6K6PBqnfvxY3a18WD2nqbAcofLlv8I9CAcwvggXZLKepq/2Rgxt
	PDLKW7SXWgtnbK6pv3xllt8/d00qNGjbcEuu0pjLvaL//cgSXmzygQMxqTGE1F5aV51j
	REobPtJix05G+SApKsCa4Hjr7hFN+dGQWkexE+62f6BWj2PkzkvprWs2mlju8RJfHHqb
	/eYQ==
X-Received: by 10.15.34.77 with SMTP id d53mr27137983eev.95.1372129047405;
	Mon, 24 Jun 2013 19:57:27 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	ci50sm32486137eeb.12.2013.06.24.19.57.26 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 24 Jun 2013 19:57:26 -0700 (PDT)
Message-ID: <51C90715.5070309@gmail.com>
Date: Tue, 25 Jun 2013 04:57:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130518 Icedove/17.0.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Moving from Bazaar (bzr) to git
References: <1371924016.6521.24.camel@mattotaupa> <51C61C84.8000901@gmail.com>
	<20130624140904.GO11182@csclub.uwaterloo.ca>
In-Reply-To: <20130624140904.GO11182@csclub.uwaterloo.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22f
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
X-List-Received-Date: Tue, 25 Jun 2013 02:57:30 -0000

On 24.06.2013 16:09, Lennart Sorensen wrote:
> On Sat, Jun 22, 2013 at 04:52:04PM -0500, Bruce Dubbs wrote:
>> Personally, I prefer subversion, but I'm not a GRUB developer.  The
>> choice of version control can be similar emacs/vi or Bourne Shell/C
>> Shell, so it really should be the choice of the primary developers.
>>
>> Using Google for 'git vs subversion' provides a lot of interesting
>> opinions.
>
> I find subversion almost as annoying as bazaar to deal with.  It makes
> it very hard to find what you want to find.  Like bazaar, the only way
> to tolerate subversion is to use a convertor to git format.

No flame-war messages please. You can voice your support pro or contra 
based on convenience for you but please don't transform this into flame war.


