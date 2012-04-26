Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNEMy-0002DQ-CS
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 22:23:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38921)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNEMv-0002Cl-R2
	for grub-devel@gnu.org; Wed, 25 Apr 2012 22:23:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNEMt-0006Xp-Qq
	for grub-devel@gnu.org; Wed, 25 Apr 2012 22:23:41 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:45794)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNEMt-0006Xe-KG
	for grub-devel@gnu.org; Wed, 25 Apr 2012 22:23:39 -0400
Received: by qcsd16 with SMTP id d16so518373qcs.0
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 19:23:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=X8tRQgqkZiUGIy2z9VvLhon3iupa1PVwhUXJcFxhYSc=;
	b=JaR9w60oI9x72DfozHC43Lpef0hIdpCghc3+5Kk6d1vzsanLhsbyLRfMiopwU3heat
	XpkHHrbmJmbjky8A+HVozzsmSWpji+Hk7q0AbstT3R081Np7C6iCyp9gA1fiN2XvqfzN
	ZzGwbngVUhqoO1h5oc/oiXJjYoPNYzHrVoKi8f1Sv6rA617fIQF61g8i6VaPfudp6yCE
	H0NasJdZeLLM3dPpFjE7hGaMhzl3FKGnFJL+BxucwF+qfGLtDr1VBIpIMs7nB3njQCt9
	aWpJ/qmGPWCTtM23w1s1ScPEZKqGHyVlsR08Coo4bJQK2BTE2QAWnrshPhAoNGyJXr3X
	Ym2g==
MIME-Version: 1.0
Received: by 10.224.178.68 with SMTP id bl4mr1266393qab.91.1335407017995; Wed,
	25 Apr 2012 19:23:37 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Wed, 25 Apr 2012 19:23:37 -0700 (PDT)
In-Reply-To: <4F986102.8070106@gmail.com>
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
	<040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
	<CAF-6-Q24uJk2NzDgBuYg+1EuHMroiXxRoWXFTJT=TjMX6ejqtA@mail.gmail.com>
	<4F986102.8070106@gmail.com>
Date: Thu, 26 Apr 2012 10:23:37 +0800
Message-ID: <CAF-6-Q3zsWawEn_zs0NiGK6BzQYn6q+OPyVFYcRZam2V9MVeGw@mail.gmail.com>
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Thu, 26 Apr 2012 02:23:43 -0000

2012/4/26 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 25.04.2012 22:21, Bean wrote:
>> On Thu, Apr 26, 2012 at 1:57 AM, Seth Goldberg <seth.goldberg@oracle.com=
> wrote:
>>> =A0Just to chime in here with some data -- I've found numerous UEFI sys=
tems' network functionality to be buggy (what a shock, right). =A0Specifica=
lly, using the TFTP APIs allow files to be retrieved, but using GRUB 2's TF=
TP stack, those same files fail to download, with the failure lying somewhe=
re within the network driver. =A0In other words, there is close coupling be=
tween the network driver and the TFTP implementation in some vendors' UEFI =
implementations such that when you try to just use SNP, you end up with ran=
dom timeouts that kill performance or dropped packets. =A0So, supporting us=
e of UEFI's TFTP APIs seems like a good thing to do to deal with those type=
s of systems.
>> Hi,
>>
>> Actually I believe the problem is not in snp, but in timeout handling
>> mechanism. I once implemented a tftp service using udp, and found its
>> performance very bad compared to the native driver. After some
>> debugging, I found out that it set an event which is signaled by snp
>> while udp set the timeout to 0 so that it always returned whether or
>> not there is available packet. When I use similar technique, my own
>> tftp run as fast as the native service.
> It's very good that you found the real reason for this brain damage. I'm
> happy that someone did. Do you have this in code/as patch?

Hi,

This requires significant modification to the driver interface, change
the definition of get_card_packet from:

static struct grub_net_buff *
get_card_packet (const struct grub_net_card *dev)

to something like this:
static struct grub_net_buff *
get_card_packet (const struct grub_net_card *dev, int timeout)

The former uses async mode and return as soon as possible, while the
later uses sync mode and wait for the packet for timeout before
returning. Perhaps you can contact the network stack author to see if
such transformation is possible.

PS: the reason why async mode doesn't work very well is because it
spent too much time in upper layers, which increase the chance of
packet loss. Each lost packet would need to be re-transmitted by
server which is a major performance killer.

--=20
Best wishes
Bean

