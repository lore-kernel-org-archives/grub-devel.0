Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g9skA-0002Og-CX
	for mharc-grub-devel@gnu.org; Tue, 09 Oct 2018 10:12:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40411)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1g9sk8-0002OZ-KQ
	for grub-devel@gnu.org; Tue, 09 Oct 2018 10:12:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1g9sk5-0000ES-HH
	for grub-devel@gnu.org; Tue, 09 Oct 2018 10:12:12 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:44764)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1g9sk5-0000Dc-7r
	for grub-devel@gnu.org; Tue, 09 Oct 2018 10:12:09 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w99E9s17164282; Tue, 9 Oct 2018 14:12:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=lGbTlBe6aM/WCyv/49oGLrlqLlecbljULUTJulZ5IWQ=;
	b=QQDjvw2QhHlvgp2VnPQ4pwkr647i8tM7xIBMKeni8gcHawbE2Tf2KjYFgD+kRagTrup+
	Lq4OgjlXciwaFOD1h9G7K1IzaS9Tr7AVxBpEYqhFZKOEM3wIV8E02p45xC83QjSWfXZJ
	xLfiUrpSVMuUQHrSxRT5PaMCZHSXIHF+BkQ0a6jJhwYX6mirLYUi+KNPuQd2Ej7av+A/
	G8hUdPxMbU8S7y23ohpfE5QtucNiqq7QirSu3gY6KlXRPA2FpohjwktzJCRFpuzFxjar
	k+sSrJbZOfUqc8iZNbo5ZdoA80LheWpCgHdPQdebbJjZBqr3Uw2XNEgKsgZ7w9TcQ4JX
	Cg== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2130.oracle.com with ESMTP id 2mxmftnn5r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 09 Oct 2018 14:12:06 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w99EC0N0008570
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 9 Oct 2018 14:12:00 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w99EBxVK016089;
	Tue, 9 Oct 2018 14:11:59 GMT
Received: from olila.i.net-space.pl (/10.175.174.86)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 09 Oct 2018 14:11:59 +0000
Date: Tue, 9 Oct 2018 16:11:53 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Ross Philipson <ross.philipson@oracle.com>
Cc: grub-devel@gnu.org, dpsmith.dev@gmail.com, eric.snowberg@oracle.com,
	javierm@redhat.com, jonmccune@google.com, kanth.ghatraju@oracle.com,
	keng-yu.lin@hpe.com, konrad.wilk@oracle.com, leif.lindholm@linaro.org, 
	mjg59@srcf.ucam.org, phcoder@gmail.com, philip.b.tricca@intel.com
Subject: Re: [PATCH v3 5/8] verifiers: Rename verify module to pgp module
Message-ID: <20181009141153.GF4472@olila.i.net-space.pl>
References: <1538559415-6233-1-git-send-email-daniel.kiper@oracle.com>
	<1538559415-6233-6-git-send-email-daniel.kiper@oracle.com>
	<0219c5b3-b3c8-3c27-d2d4-ed04dcec3507@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0219c5b3-b3c8-3c27-d2d4-ed04dcec3507@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9040
	signatures=668706
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810090140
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
X-List-Received-Date: Tue, 09 Oct 2018 14:12:13 -0000

On Fri, Oct 05, 2018 at 12:24:18PM -0400, Ross Philipson wrote:
> On 10/03/2018 05:36 AM, Daniel Kiper wrote:
> > Just for clarity. No functional change.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  grub-core/Makefile.core.def |    4 +-
> >  grub-core/commands/pgp.c    | 1018 +++++++++++++++++++++++++++++++++++++++++++
> >  grub-core/commands/verify.c | 1018 -------------------------------------------
> >  3 files changed, 1020 insertions(+), 1020 deletions(-)
> >  create mode 100644 grub-core/commands/pgp.c
> >  delete mode 100644 grub-core/commands/verify.c
> >
> > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > index dfcc95d..3008b58 100644
> > --- a/grub-core/Makefile.core.def
> > +++ b/grub-core/Makefile.core.def
> > @@ -888,8 +888,8 @@ module = {
> >  };
> >
> >  module = {
> > -  name = verify;
> > -  common = commands/verify.c;
> > +  name = pgp;
> > +  common = commands/pgp.c;
> >    cflags = '$(CFLAGS_POSIX)';
> >    cppflags = '-I$(srcdir)/lib/posix_wrap';
> >  };
> > diff --git a/grub-core/commands/pgp.c b/grub-core/commands/pgp.c
> > new file mode 100644
> > index 0000000..d5d7c0f
> > --- /dev/null
> > +++ b/grub-core/commands/pgp.c
> > @@ -0,0 +1,1018 @@
>
> [snip]
>
> > diff --git a/grub-core/commands/verify.c b/grub-core/commands/verify.c
> > deleted file mode 100644
> > index d5d7c0f..0000000
> > --- a/grub-core/commands/verify.c
> > +++ /dev/null
> > @@ -1,1018 +0,0 @@
>
> [snip]
>
> Scanning through this in a split view, the new file looks exactly the
> same as the old one. Shouldn't this just be a git mv (a rename commit)
> instead of deleting the old file and adding a new one?

I did "git mv" but "git format-patch" produced this. I am not sure that
"git format-patch" is sufficiently smart to produce shorter stuff.

Daniel

