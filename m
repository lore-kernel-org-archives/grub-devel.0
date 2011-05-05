Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QI1s6-00078l-Pn
	for mharc-grub-devel@gnu.org; Thu, 05 May 2011 12:57:50 -0400
Received: from eggs.gnu.org ([140.186.70.92]:39725)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goswin-v-b@web.de>) id 1QI1s4-00076t-5d
	for grub-devel@gnu.org; Thu, 05 May 2011 12:57:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <goswin-v-b@web.de>) id 1QI1s3-0003lw-Ai
	for grub-devel@gnu.org; Thu, 05 May 2011 12:57:48 -0400
Received: from fmmailgate01.web.de ([217.72.192.221]:50918)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goswin-v-b@web.de>) id 1QI1s3-0003lZ-4k
	for grub-devel@gnu.org; Thu, 05 May 2011 12:57:47 -0400
Received: from smtp02.web.de  ( [172.20.0.184])
	by fmmailgate01.web.de (Postfix) with ESMTP id B03C518E5585F
	for <grub-devel@gnu.org>; Thu,  5 May 2011 18:57:44 +0200 (CEST)
Received: from [78.43.204.177] (helo=frosties.localnet)
	by smtp02.web.de with asmtp (TLSv1:AES256-SHA:256) (WEB.DE 4.110 #2)
	id 1QI1s0-0006nK-00
	for grub-devel@gnu.org; Thu, 05 May 2011 18:57:44 +0200
Received: from mrvn by frosties.localnet with local (Exim 4.72)
	(envelope-from <goswin-v-b@web.de>) id 1QI1s0-0002ir-5f
	for grub-devel@gnu.org; Thu, 05 May 2011 18:57:44 +0200
From: Goswin von Brederlow <goswin-v-b@web.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Raid5 regression
In-Reply-To: <4DC2B665.8020408@cfl.rr.com> (Phillip Susi's message of "Thu, 05
	May 2011 10:38:29 -0400")
References: <4DC0124A.7010508@cfl.rr.com> <4DC067F1.4060901@cfl.rr.com>
	<871v0ebtfn.fsf@frosties.localnet> <4DC1597C.1040507@cfl.rr.com>
	<4DC16C3B.5000800@cfl.rr.com> <4DC16F14.1040505@gmail.com>
	<4DC19CD9.20702@cfl.rr.com> <4DC1B5DF.2040905@gmail.com>
	<4DC2B665.8020408@cfl.rr.com>
User-Agent: Gnus/5.110009 (No Gnus v0.9) XEmacs/21.4.22 (linux, no MULE)
Date: Thu, 05 May 2011 18:57:44 +0200
Message-ID: <8739ktytiv.fsf@frosties.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Sender: goswin-v-b@web.de
X-Sender: goswin-v-b@web.de
X-Provags-ID: V01U2FsdGVkX1/rMdSeDywIT+9Lm+A3QlJu6mjFhsljEzy7kyjF
	8zArsPHFXUaFvrMK4O2hc2b1HUuJwCxIrkZ5XSg5C7VcVEqI6z oQPEViJ9o=
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4-2.6
X-Received-From: 217.72.192.221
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
X-List-Received-Date: Thu, 05 May 2011 16:57:49 -0000

Phillip Susi <psusi@cfl.rr.com> writes:

> On 5/4/2011 4:23 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> Ideally by using 1.1 metadata. It's in the end of the device but
>> contains enough data to unambigously tell if it belongs to disk or
>> partition.
>
> You mean 1.0?  I guess I'll have to try that.

I just use 1.2, 4k from the start. That is never ambigous.

MfG
        Goswin

