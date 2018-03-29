Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1YXd-0001Fy-D7
	for mharc-grub-devel@gnu.org; Thu, 29 Mar 2018 10:28:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49289)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mike.travis@hpe.com>) id 1f1YXa-0001FV-Vn
	for grub-devel@gnu.org; Thu, 29 Mar 2018 10:28:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mike.travis@hpe.com>) id 1f1YXX-0006kW-Pt
	for grub-devel@gnu.org; Thu, 29 Mar 2018 10:28:34 -0400
Received: from g4t3426.houston.hpe.com ([15.241.140.75]:12142)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mike.travis@hpe.com>) id 1f1YXX-0006gW-IJ
	for grub-devel@gnu.org; Thu, 29 Mar 2018 10:28:31 -0400
Received: from G1W8107.americas.hpqcorp.net (g1w8107.austin.hp.com
	[16.193.72.59])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-SHA384 (256/256 bits))
	(No client certificate requested)
	by g4t3426.houston.hpe.com (Postfix) with ESMTPS id 5E98471;
	Thu, 29 Mar 2018 14:28:30 +0000 (UTC)
Received: from G4W9122.americas.hpqcorp.net (2002:10d2:1511::10d2:1511) by
	G1W8107.americas.hpqcorp.net (2002:10c1:483b::10c1:483b) with Microsoft
	SMTP Server (TLS) id 15.0.1178.4; Thu, 29 Mar 2018 14:27:58 +0000
Received: from NAM01-BN3-obe.outbound.protection.outlook.com (15.241.52.12) by
	G4W9122.americas.hpqcorp.net (16.210.21.17) with Microsoft SMTP
	Server (TLS)
	id 15.0.1178.4 via Frontend Transport; Thu, 29 Mar 2018 14:27:58 +0000
Authentication-Results: spf=none (sender IP is )
	smtp.mailfrom=mike.travis@hpe.com; 
Received: from [134.15.0.111] (192.48.179.6) by
	TU4PR8401MB0862.NAMPRD84.PROD.OUTLOOK.COM (2a01:111:e400:7710::21) with
	Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P256) id 15.20.631.10;
	Thu, 29 Mar 2018 14:27:55 +0000
Subject: Re: [PATCH 1/1] Fix PCIe LER when GRUB2 accesses non-enabled MMIO
	data from VGA
To: Daniel Kiper <dkiper@net-space.pl>, The development of GNU GRUB
	<grub-devel@gnu.org>, Tony Ernst <tony.ernst@hpe.com>
References: <20180328164217.055369533@stormcage.americas.sgi.com>
	<20180328164217.181868854@stormcage.americas.sgi.com>
	<20180329090251.GA8512@router-fw-old.local.net-space.pl>
	<20180329092901.4epfxvesctcwnizp@mazu>
	<20180329093657.GA8913@router-fw-old.local.net-space.pl>
From: Mike Travis <mike.travis@hpe.com>
Message-ID: <980198ab-0245-ac25-31ee-41ffcfbf0f58@hpe.com>
Date: Thu, 29 Mar 2018 07:27:50 -0700
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180329093657.GA8913@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: [192.48.179.6]
X-ClientProxiedBy: MWHPR04CA0054.namprd04.prod.outlook.com
	(2603:10b6:300:6c::16) To TU4PR8401MB0862.NAMPRD84.PROD.OUTLOOK.COM
	(2a01:111:e400:7710::21)
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-HT: Tenant
X-MS-Office365-Filtering-Correlation-Id: d1af7c4b-8634-492c-9905-08d59581441f
X-Microsoft-Antispam: UriScan:(222181515654134); BCL:0; PCL:0;
	RULEID:(7020095)(4652020)(8989060)(48565401081)(5600026)(4604075)(2017052603328)(7153060)(7193020);
	SRVR:TU4PR8401MB0862; 
X-Microsoft-Exchange-Diagnostics: 1; TU4PR8401MB0862;
	3:Zg6TG1Y6KK1NJdZUB6LJxbC0c5KFJ5I0TxXTM9i5WZXAzjrxV5FxSMXouXN4BHiJ7i3QtYuopouPI8M7hHfM2lffcwMzW8q57GFvz6RAFNO0+/shSTkssDFAu+Ko658cCtbSV/yLL8VvvU2Qvh7QncWDlSzSvYdyzQ9GghbWZTg0HNnq7n8Z3FOIij0mDccc1OGtoKJS1en41xpS9mWCVQ2nBu1jS4rlyQYZRsM5oH8itbEmUWdLIRHCyzyk7lbUgGrShA7G8g9AbUnuh7ZD550QLVWu6b2met5v8qUafRI=;
	25:VC937Va2a2iBnQYciM7B1Z2TUfWB6rDaonTyBot7iKrqIkq92BR6inY9xqn20e9dn2evOlgCpg8zEuH1pSFLWQg3R9jIqkudt+3aCHeYxmDf7dFeedaVL1x/h7hOOcblnQji/RsfozG1Eqc5t35ETOoe3Wv6RD2F53OOd5om8mJZ/j/4kE0ezAQvLQp4DQ3PPavWLZb0XOiUWI41atva2KX347sQlM6s/c6hKHTxMKkO0/FVfOohjkzr6WV9cHr2k9ciyCVcMv0y9IfUCjmklVoCXozf2YzM80S14ZxByVIzurOf9Q+Gvdw1Zf7SqZxtLw7JgS0Lv3MWCAS7xPiOUw==;
	31:gpLam//2gQMhA5bumS5V2PG9lUpKKSFKi+2OM1cePJU9bHwUcBCzvn8oeI2kCeknrficfUDWVSFduIv0LyoyauTpDrvhuB/vb0Vii+uZzUqr7HFme61ars4lxq8oeS3njsMu5R9NN0JoVCqUjDPcP5o14405o669KgY+4bxvzIJCtkBEOGj5XNft6NIO6Zih0dO8YCmsyioq52pVxYGXL6/s6LSKbCwV7r4N/AmOfU4=
X-MS-TrafficTypeDiagnostic: TU4PR8401MB0862:
X-Microsoft-Exchange-Diagnostics: 1; TU4PR8401MB0862;
	20:T9FkE7QlLbeiu3HVlye4PbH5I8dnGUfwUdImnTw0LASeAX6YcV91PbOGLC+ICqi0xGs13f1Ri6jej1D8eoqtYvOq9mXBNCzuc8WqDZRUNopyzUqGwlcimrih5fHspv5VSCiJjucqLRZrdt9dkyT3KmuiHgISHT0gsdM0S9o17krxop+Q0t1WgJlvI0lry9kHQ+vzxyDJaPe+9rlMFpCTA1UTts0uPcp81oAEUEakY6g5zw15ZM5LgDzD5OF1cFvb56XQPwXh23YMySohKDCkW1KCN/EOWnINT613dlFIVI+BKPnl9Oy4CWN1kSs5SEnR7IYnwqA5KceD+OjpxL+ot9D6sFUqRTi09sc66kN9rZ45Hrj/ChwdmQA2erVeKtmwUiHO00azuwhYFi3BO0yE648eTYinK19vZcbpMD32dTZl31fTP6SYhzdgbCV6t48UvAkKkcjbIYS4rm8mj6BTPwkujXaPnMYqlSUIltT5Lbh/Rcx8R55fPAzui4l4xbuj;
	4:pBEm9xKHtrvKpq9zXl6hXdDI+4RxtsE8Pmd5a/5gDGT7mQH8BJaXe8WfuCK7vEYTsyE7M7yWZ7eLqvBrxvp/c+1hpPsFECXfoh7R/sugGmgwS1FT/geB82gyBVwCkP+4mxMuqJf+hWYr3096LMEgrCmUO1Xj9cmaBUSxYceMbtJVGlBShxTTHviTXIJziOob775emncJuPHA/p3j513o7LrlhoL68BZ1WL22rVV3NVWfSdW/Qp0wmdus6++HzrzsjNzgEHfcUxBWDZxMeEsTfe38wOsFN0FYWq8urRuXwqPulDos2HUAX5Nk7AQClj7PJtHbWsGAeqQ8ztoGVKTB+t+tpfzaTmtea4tR2JRZcT4=
X-Microsoft-Antispam-PRVS: <TU4PR8401MB0862A5CBC67B5992F219990DE7A20@TU4PR8401MB0862.NAMPRD84.PROD.OUTLOOK.COM>
X-Exchange-Antispam-Report-Test: UriScan:(227479698468861)(222181515654134);
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(3002001)(93006095)(93001095)(3231221)(944501327)(52105095)(10201501046)(6055026)(6041310)(20161123564045)(20161123562045)(20161123558120)(20161123560045)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(6072148)(201708071742011);
	SRVR:TU4PR8401MB0862; BCL:0; PCL:0; RULEID:;
	SRVR:TU4PR8401MB0862; 
X-Forefront-PRVS: 0626C21B10
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(6049001)(366004)(396003)(39860400002)(39380400002)(346002)(376002)(199004)(189003)(52314003)(316002)(31686004)(2906002)(50466002)(305945005)(7736002)(486005)(2616005)(16576012)(68736007)(49976009)(6486002)(478600001)(93886005)(105586002)(36756003)(86362001)(67846002)(59450400001)(386003)(53546011)(446003)(486005)(97736004)(76176011)(476003)(52116002)(956004)(11346002)(3846002)(6116002)(64126003)(16526019)(26005)(230700001)(110136005)(31696002)(8936002)(23746002)(229853002)(106356001)(58126008)(81156014)(8676002)(81166006)(53936002)(6666003)(6636002)(25786009)(3260700006)(5660300001)(65956001)(65826007)(66066001)(65806001)(47776003)(6246003)(78286006);
	DIR:OUT; SFP:1102; SCL:1; SRVR:TU4PR8401MB0862; H:[134.15.0.111];
	FPR:; SPF:None; LANG:en; PTR:InfoNoRecords; A:1; MX:1; 
Received-SPF: None (protection.outlook.com: hpe.com does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?Windows-1252?Q?1; TU4PR8401MB0862;
	23:pVvMqx3u0DK5i/9GnaVVdjMpB+j64U9Novo?=
	=?Windows-1252?Q?ll/jN3Om5NaK3kd77DQZcLKk9WzOvXnfOd1h9imi2hw48NugCKAdyfFF?=
	=?Windows-1252?Q?D9hlpQABX5hdzLUeTTgjg2ulT/GHVk90XB+0hv2aDqn65kpf/JuspzeQ?=
	=?Windows-1252?Q?2dJnHC9aoXalcPUa/OIi8plQhQL9JEHpqG3Xab48dB1fNORL1cqbnOLr?=
	=?Windows-1252?Q?F9WWoupTgxjKLR2IKGjxpTZhaLBQ3zwo2qOQBK44z5XEx/ERFTPt6h4J?=
	=?Windows-1252?Q?UvWl0MWSeFmPuMR44Bel84qdSjz+weRqZl/1dg/Kn9GXjODEcxWbjR52?=
	=?Windows-1252?Q?FZ8c0HQhJb0s1q2SxfyMM/bQKamLxJRuxsAaqfAtZS2rrIN9xvRkpkoP?=
	=?Windows-1252?Q?RtdcTqhFWiHbv8kCnoSXH+NEUxWVsXPa+d2BaDWRsiZ4vw5fqVucHUTL?=
	=?Windows-1252?Q?c+SSC12pL7Ey4TrxQbhI7uqeUz/V9sUngCu9Gg0IDeZs6ok91dm6ecM2?=
	=?Windows-1252?Q?J0UkmH9iIYIhrO5I+LC7jFi5uuFtI4mxcKn7kfOx/e8zzVvl9z0fcjqJ?=
	=?Windows-1252?Q?ByyrYqm/ge2VuN1tR0x+HIjudJKlAtmR2nd7Dr8P7inrFLcczHAi/1Hq?=
	=?Windows-1252?Q?kcCEShzFMba82JoxxEVsExS+ez3x9kfYRJJP5x2QVinW/e9a9fGDysD2?=
	=?Windows-1252?Q?OMCU0DVJmHfnIgju+/JW55Dh6XCMaVYU6XBLMFybyuMuXhltmVaeu0S7?=
	=?Windows-1252?Q?zOsOj+btunarDdlPLuNYsgrUJb4BoBlTQB6GxrkeeDPiWsoNtBJEc1JX?=
	=?Windows-1252?Q?cQRfbF0zzGxQBe11/nIfOoTPLbkandx3uw2ItEy9a2BG7ZXK06fSi2FY?=
	=?Windows-1252?Q?4A+/rXoeNkMCx7Jmq5joSZsE+hNf1+9JkwGG4V1FUEvx7szoJ+caB9AO?=
	=?Windows-1252?Q?8DrVAsilTNPcdrem9C5xbyDprPgEVF09IeqA/XAHVis/SI/kskrETXYC?=
	=?Windows-1252?Q?6kf+Ibm213QaTHZYPNcuCIUreNGgdHJ1PIsc+srNB1agGKjMpmhhCcFe?=
	=?Windows-1252?Q?wZfUOoxsmuq0ZgD7lRd3Up8ZU0R+72FJ39hw1DIQ5JisVqVfEUrI902z?=
	=?Windows-1252?Q?DsEXVbLF2W/s7GYxqyXqALPDIs1bqiuZ74pk+NbIsZtnPoKGl8PKpyZM?=
	=?Windows-1252?Q?wjA6PCaG0LgXtiMYh9/xVY4DsikEO51DT+baAHpnJLQ3HA0Y11zJPnGS?=
	=?Windows-1252?Q?kQN/nVzHkEdwfSXsO60vVW1BX7wasJrWnmfEk7fBOpu9VaaqoU+UuEMq?=
	=?Windows-1252?Q?zP7gFo2TckMD3U0mE9kVzi0cM4RZmkUsHijb3p+HI/Sd1kDSEg+TyKUR?=
	=?Windows-1252?Q?LWKZPS8YrCGHJIN/sSNaoHQnLBhTmXpX0Rl+bDBSreNH4gftYatxeBow?=
	=?Windows-1252?Q?yKAkiqEaC3pBdcZe1fEZNrnp406tzEbqbFd6g6Fyv2aicrxIZ6gsrBhr?=
	=?Windows-1252?Q?EUeKjeR/u29pN6kzDZZ6IQ7k6XGoRxnLBvfv9tJzPwHD3DGFvRFGlw05?=
	=?Windows-1252?Q?3dKb4dJSOgqxl2HX5BQPSB1Kn6VQBVWSGlOExfafLyHK16ZN90vE9QY+?=
	=?Windows-1252?Q?MkYXROgUbIjouPzR+fnYr2qk=3D?=
X-Microsoft-Antispam-Message-Info: Iii4sWk/QNxyvXJdqtg0FpXbxas1Gly18VT/W/9ndPPzIRvcwlz874L7jrVuQBCA0/tU2Ij59QEoghjnHhchHVYVNT325ntgxZsjVTDUm/Ws0EvcaP1NeT0jBKl8xoN3NOSYWEw69G+PkCk4EcM7n/ILHckMnBYSlB1wgikh4+2Nworu96zfSL2AFcp3IDpO
X-Microsoft-Exchange-Diagnostics: 1; TU4PR8401MB0862;
	6:q66E1kPafjbXqoN05QX1GCpcJQ9HOagE4HTr3NP3r0roUXWfhblICiSjyToBZk1hUQYVbFDJ5cnfBrN3KY4cgEvQjD1u6ZlswBwYFCKYDh93mRgb6lcDyWbf+PsjigE4W2VMonnxxvvcOMLGBVh2DbJ8yUTcFilA20i8IKNrgOe8yll1W/rZmfaa84xsJObH95SIbxmP63Nuu6IMWst5T/V6bsAcuPAxojVOtr3i3c4VJmY963/E5MsrI0alpU4xMKg0kPDTJAIYqKK4yMEIyE/mEQR54HsxHH9LMsZG17qp226iBTeqJMCrIP8b1/+Ep9ycEPbMMHTpPnvxUOqJl1nbKKf6WAOkvTMtaHaUNPgmghMRCcpBSXcWkJJ/FYSgYYxm7n06HNtASLkD7x2ZYS4ffi3zKuw3pniqPCbOrv895JYXiJIR2/iftJKu87shcwOdN+a5aK/qhlgyJ6PPIQ==;
	5:paOohZnCv3b0pp08xcQjhh+4lkKMNZi3H+NCrjjR62G+5vMU9sCpLjDhemWDY3FTO2GSg+bHBEicvslu/uaMoLZ6iNqeTeSwLscYQUQth7XtjwxUGLqFTVGnd4wDIb5Ivc7YpxjSFlA9N0sxLH8NGS09sL7LO6DiogyXjBpVbR4=;
	24:wPfLw8W9/IAKM0+fnmnogBKXvI5To4+xINJjzGrhuZivScWab4FCgdv16l7aePo4g1t6bJ5oupP/I4tmOWYhymkbESOgy8ekj36/UQmKvBY=
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-Microsoft-Exchange-Diagnostics: 1; TU4PR8401MB0862;
	7:k/llKwsq0N+eYVrAX6r13s5k1Jd8oDJ/3xtM4xQq8ZD7UFoSuZAI3gViVqYJUo6sPwPpxsZFSfnXkAxDFU09BMIkMwWYE8oAQQqObbRJVKSFn0x3M/EB2UjIXiWsavrgGf9m0sCOwCj12OF3GotGTSRNqOlUFG8CT00n3NCQrYMs4HyN4lN9T5mBnhX82Iqv5u2gnEXtqAHlWxSlefLJRkOeHGOuC0fW8yKjrwkGYltJFfmMbuK65zpgFsHoVZdD
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Mar 2018 14:27:55.6222 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1af7c4b-8634-492c-9905-08d59581441f
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TU4PR8401MB0862
X-OriginatorOrg: hpe.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 15.241.140.75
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
X-List-Received-Date: Thu, 29 Mar 2018 14:28:36 -0000



On 3/29/2018 2:36 AM, Daniel Kiper wrote:
> On Thu, Mar 29, 2018 at 05:29:01PM +0800, Michael Chang wrote:
>> On Thu, Mar 29, 2018 at 11:02:51AM +0200, Daniel Kiper wrote:
>>> On Wed, Mar 28, 2018 at 11:42:18AM -0500, mike.travis@hpe.com wrote:
>>>> A GPU inserted into a PCIe I/O slot disappears during system startup.
>>>> The problem centers around GRUB and a specific VGA init function in
>>>> efi_uga.c.  This causes an LER (link error recorvery) because the MMIO
>>>> memory has not been enabled before attempting access.
>>>>
>>>> The fix is to add the same coding used in other VGA drivers, specifically
>>>> to add a check to insure that it is indeed a VGA controller.  And then
>>>> enable the MMIO address space with the specific bits.
>>>>
>>>> Signed-off-by: Mike Travis <mike.travis@hpe.com>
>>>> Reviewed-by: Michael Chang <mchang@suse.com>
>>>> Reviewed-by: Daniel Kiper <dkiper@net-space.pl>
>>>
>>> Well, please do not add somebody RB tag if he/she did not explicitly
>>> asked you to do that. And even in that case I was not able to look at
>>> this patch in advance. So, my RB should not be here. Additionally, in
>>> this situation I would like to ask if Michael approved his RB?
>>
>> We did have discussion about the patch before it was submitted upstream but I
>> did not ask for RB as well.
>>
>>> Anyway, patch LGTM except one nitpick. I will apply the patch, in a week or
>>> so, with Michael's RB if I get confirmation that he approved it earlier.
>>
>> As I did not ask for it, it has to be removed.
> 
> OK, I will commit this patch without your RB.
> 
> Daniel
> 

Sorry, I was not aware of this custom.  I thought that if someone 
reviewed the code then that was an indication that it should be noted. 
I am aware of the more restrictive Acked-by which is normally sent by 
the "acker" to the submitter.  I will be more mindful of this in the 
future.  (This is my first posting to any of the GNU mail lists).

Thanks,
Mike

