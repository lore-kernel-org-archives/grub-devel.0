Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h3lzm-0001C0-Sg
	for mharc-grub-devel@gnu.org; Tue, 12 Mar 2019 14:19:22 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41055)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1h3lzk-0000rh-41
	for grub-devel@gnu.org; Tue, 12 Mar 2019 14:19:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1h3lhT-0006Fv-Us
	for grub-devel@gnu.org; Tue, 12 Mar 2019 14:00:29 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:32916)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <konrad.wilk@oracle.com>)
	id 1h3lhI-0005yT-Fq
	for grub-devel@gnu.org; Tue, 12 Mar 2019 14:00:18 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2CHrqvf160374
	for <grub-devel@gnu.org>; Tue, 12 Mar 2019 18:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to :
	subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=8o8V3byLTNBglwnzLNUm8HF3fDAkIFxm00wpGD/V30E=;
	b=btHDQsGMafoTuxjPsevqTeiZUIFceWKk/F3dAo2Cjz+6ux4gWf9yQYKOuPKuyPE/2zfl
	yc7/Ndb9EyaTbG2I0FBxon8yZlVha4VS/mlepidAzfFxaIxu6cvAY8zafLHBE5gciUsS
	GOWV7TCvhzeVI1XxTqzv2mFyFvFmIk2qXqfhClNG5JGRYuYwSTiRac4ehuS/kJ3GDFsL
	/Qp52nfbyD0eTAuw6j/oy7/5kXuKPPUPs3DB/jg2aySUdReK9iXseBFIlZx9q6tH+mmm
	nD5tChTA8ChCH9fXTeiIXDdfcTfp0mJdH8KVBM/5U1tbZql912Hr8yGiB7ONHZbknq8V
	/A== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2r44wu6crh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 12 Mar 2019 18:00:11 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x2CI0A98018023
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Tue, 12 Mar 2019 18:00:10 GMT
Received: from abhmp0016.oracle.com (abhmp0016.oracle.com [141.146.116.22])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x2CI0A9J018515
	for <grub-devel@gnu.org>; Tue, 12 Mar 2019 18:00:10 GMT
Received: from char.us.oracle.com (/10.152.32.25)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 12 Mar 2019 11:00:10 -0700
Received: by char.us.oracle.com (Postfix, from userid 1000)
	id 4F7F96A0121; Tue, 12 Mar 2019 14:00:09 -0400 (EDT)
Date: Tue, 12 Mar 2019 14:00:09 -0400
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.04 freeze date announcement
Message-ID: <20190312180009.GA16290@char.us.oracle.com>
References: <CAEaD8JOh1y_huXu4PcGm--Pr394m3YBGBcFOxwX3nfP6WgAU7Q@mail.gmail.com>
	<20190312122230.3sljdg4bhum3hhgn@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190312122230.3sljdg4bhum3hhgn@tomti.i.net-space.pl>
User-Agent: Mutt/1.9.1 (2017-09-22)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9193
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903120122
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Tue, 12 Mar 2019 18:19:21 -0000

On Tue, Mar 12, 2019 at 01:22:30PM +0100, Daniel Kiper wrote:
> Hi,
> 
> On Fri, Mar 01, 2019 at 12:31:40PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> > Hello everyone!
> >
> > We are happy to announce that the upcoming release of Grub 2.04 is expected
> > in March. In order to prepare the release we would freeze on Monday, March

March 30th? So tarballs on April 1st :-)
> > 11, 23:59:59 UTC. From that point no new features are accepted unless there
> > is a very good reason to. We will still accept bugfixes. In fact we kindly
> > ask to test systems and features you care about
> 
> Just a kind reminder that freeze is in force now. Only fixes will be
> accepted. All features will be reviewed if time allows but will be
> committed after the release.
> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

